#!/usr/bin/env python3
"""Create the OpenSearch Serverless kNN vector index required by Bedrock Knowledge Base.

Uses only Python stdlib — no boto3/botocore dependency.
Credentials are read from the environment that Terraform is already running in.

Required env vars: REGION, ENDPOINT, INDEX_NAME, VECTOR_FIELD, TEXT_FIELD,
                   METADATA_FIELD, DIMENSIONS
"""
import configparser
import datetime
import hashlib
import hmac
import json
import os
import subprocess
import time
import urllib.error
import urllib.request

# ── Config from Terraform environment ─────────────────────────────────────────

region     = os.environ["REGION"]
endpoint   = os.environ["ENDPOINT"]
index_name = os.environ["INDEX_NAME"]
vec_field  = os.environ["VECTOR_FIELD"]
txt_field  = os.environ["TEXT_FIELD"]
meta_field = os.environ["METADATA_FIELD"]
dimensions = int(os.environ["DIMENSIONS"])

# ── Credential resolution (same precedence as AWS SDKs) ───────────────────────

def get_credentials():
    ak = os.environ.get("AWS_ACCESS_KEY_ID")
    sk = os.environ.get("AWS_SECRET_ACCESS_KEY")
    st = os.environ.get("AWS_SESSION_TOKEN", "")
    if ak and sk:
        return ak, sk, st

    # Credentials file
    profile   = os.environ.get("AWS_PROFILE", os.environ.get("AWS_DEFAULT_PROFILE", "default"))
    creds_file = os.path.expanduser(os.environ.get("AWS_SHARED_CREDENTIALS_FILE", "~/.aws/credentials"))
    if os.path.exists(creds_file):
        cfg = configparser.ConfigParser()
        cfg.read(creds_file)
        if profile in cfg:
            s = cfg[profile]
            ak = s.get("aws_access_key_id", "")
            sk = s.get("aws_secret_access_key", "")
            st = s.get("aws_session_token", "")
            if ak and sk:
                return ak, sk, st

    # Fall back to AWS CLI (handles SSO, instance profiles, etc.)
    result = subprocess.run(
        ["aws", "configure", "export-credentials", "--format", "env"],
        capture_output=True, text=True,
    )
    if result.returncode == 0:
        vals = {}
        for line in result.stdout.strip().splitlines():
            k, _, v = line.lstrip("export ").partition("=")
            vals[k.strip()] = v.strip()
        ak = vals.get("AWS_ACCESS_KEY_ID", "")
        sk = vals.get("AWS_SECRET_ACCESS_KEY", "")
        st = vals.get("AWS_SESSION_TOKEN", "")
        if ak and sk:
            return ak, sk, st

    raise RuntimeError("Could not resolve AWS credentials from environment, credentials file, or AWS CLI")


access_key, secret_key, session_token = get_credentials()

# ── SigV4 signing (stdlib only) ────────────────────────────────────────────────

def _hmac(key, msg):
    k = key if isinstance(key, bytes) else key.encode()
    return hmac.new(k, msg.encode() if isinstance(msg, str) else msg, hashlib.sha256).digest()


def _signing_key(secret, date_str, region, service):
    return _hmac(_hmac(_hmac(_hmac(f"AWS4{secret}", date_str), region), service), "aws4_request")


def signed_request(method, url, body):
    now      = datetime.datetime.utcnow()
    amz_date = now.strftime("%Y%m%dT%H%M%SZ")
    date_str = now.strftime("%Y%m%d")
    host     = url.split("//", 1)[1].split("/", 1)[0]
    path     = "/" + url.split("//", 1)[1].split("/", 1)[1] if "/" in url.split("//", 1)[1] else "/"
    body_hash = hashlib.sha256(body).hexdigest()

    headers = {
        "host":                  host,
        "x-amz-date":           amz_date,
        "x-amz-content-sha256": body_hash,
        "content-type":         "application/json",
    }
    if session_token:
        headers["x-amz-security-token"] = session_token

    sorted_h          = sorted(headers.items())
    canonical_headers = "".join(f"{k}:{v}\n" for k, v in sorted_h)
    signed_headers    = ";".join(k for k, _ in sorted_h)
    canonical_request = "\n".join([method, path, "", canonical_headers, signed_headers, body_hash])

    scope          = f"{date_str}/{region}/aoss/aws4_request"
    string_to_sign = "\n".join(["AWS4-HMAC-SHA256", amz_date, scope,
                                 hashlib.sha256(canonical_request.encode()).hexdigest()])
    sig = _hmac(_signing_key(secret_key, date_str, region, "aoss"), string_to_sign).hex()

    final = {k: v for k, v in headers.items() if k != "host"}
    final["Authorization"] = (
        f"AWS4-HMAC-SHA256 Credential={access_key}/{scope}, "
        f"SignedHeaders={signed_headers}, Signature={sig}"
    )
    return urllib.request.Request(url, data=body, headers=final, method=method)


# ── Create index ───────────────────────────────────────────────────────────────

body = json.dumps({
    "settings": {"index.knn": True},
    "mappings": {
        "properties": {
            vec_field:  {
                "type":      "knn_vector",
                "dimension": dimensions,
                "method":    {"name": "hnsw", "space_type": "l2", "engine": "faiss"},
            },
            txt_field:  {"type": "text"},
            meta_field: {"type": "text", "index": False},
        }
    },
}).encode()

url = f"{endpoint}/{index_name}"

for attempt in range(12):
    try:
        resp = urllib.request.urlopen(signed_request("PUT", url, body))
        print("Index created:", resp.read().decode())
        break
    except urllib.error.HTTPError as exc:
        err = exc.read().decode()
        if "resource_already_exists_exception" in err:
            print("Index already exists, skipping.")
            break
        raise RuntimeError(f"OpenSearch {exc.code}: {err}") from exc
    except urllib.error.URLError:
        if attempt < 11:
            print(f"Collection not yet reachable (attempt {attempt + 1}/12), retrying in 5 s...")
            time.sleep(5)
        else:
            raise
