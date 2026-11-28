# https://github.com/cloudposse/terraform-aws-cloudfront-s3-cdn
locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-cloudfront-s3-cdn"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

inputs = {

  # --- DNS / Aliases ---
  aliases = []
  # external_aliases  = []    # Additional CNAMEs without Route53 records
  dns_alias_enabled = false # Set true to create Route53 alias records
  # dns_allow_overwrite = false
  parent_zone_id        = null
  public_hosted_zone_id = null
  public_dns_region     = local.region_vars.locals.aws_region
  public_dns_profile    = "domain-shared"
  parent_zone_name      = ""

  # --- ACM Certificate (must be provisioned in us-east-1 for CloudFront) ---
  # acm_certificate_arn      = ""
  # minimum_protocol_version = ""   # Defaults to TLSv1.2_2021 when cert is set

  # --- Origin (S3) ---
  # origin_bucket                      = null   # Provide to reuse an existing bucket; omit to create a new one
  origin_path          = "" # Optional subpath in the bucket (must start with /)
  origin_force_destroy = false
  # override_origin_bucket_policy      = true
  block_origin_public_access_enabled = false
  bucket_versioning                  = "Disabled" # "Enabled", "Disabled", "Suspended"
  encryption_enabled                 = true

  # --- Website Mode ---
  # Disabled for vanilla CloudFront/S3 (private bucket accessed via OAI/OAC)
  website_enabled = false

  # --- CloudFront Distribution ---
  default_root_object  = "index.html"
  distribution_enabled = true
  # comment            = "Managed by Terraform"
  # PriceClass_100 covers North America + Europe (includes UK and US edge locations)
  # Use PriceClass_200 or PriceClass_All only if serving Asia/Pacific/other regions too
  price_class = "PriceClass_100"
  # http2and3 enables QUIC/HTTP3 for lower latency, with HTTP/2 fallback
  http_version = "http2and3"
  ipv6_enabled = true
  # wait_for_deployment = true
  # web_acl_id         = ""

  # --- Viewer Protocol / Cache Behaviour ---
  viewer_protocol_policy   = "redirect-to-https" # allow-all, https-only, redirect-to-https
  minimum_protocol_version = "TLSv1.2_2021"
  allowed_methods          = ["GET", "HEAD"]
  cached_methods           = ["GET", "HEAD"]
  compress                 = true
  # 24h default TTL — appropriate for corporate static content that changes infrequently.
  # Override per-deployment or via Cache-Control response headers for finer control.
  default_ttl = 86400
  min_ttl     = 0
  max_ttl     = 31536000
  forward_query_string = false
  forward_cookies      = "none" # "all" or "none"
  # forward_cookies_whitelisted_names = []
  forward_header_values = ["Access-Control-Request-Headers", "Access-Control-Request-Method", "Origin"]
  # query_string_cache_keys           = []
  # trusted_signers                   = []
  # trusted_key_groups                = []

  # --- CORS ---
  cors_allowed_headers = ["*"]
  cors_allowed_methods = ["GET"]
  cors_allowed_origins = []
  cors_expose_headers  = ["ETag"]
  cors_max_age_seconds = 3600

  # --- Origin Access ---
  origin_access_type = "origin_access_identity" # or "origin_access_control"

  # Origin Shield adds regional caching; choose a region close to the S3 origin to reduce origin requests.

  # --- Deployment IAM ---
  deployment_principal_arns = {} # map(list(string)): { "arn:aws:iam::123:role/cicd" = [""] }
  deployment_actions = [
    "s3:PutObject",
    "s3:PutObjectAcl",
    "s3:GetObject",
    "s3:DeleteObject",
    "s3:ListBucket",
    "s3:ListBucketMultipartUploads",
    "s3:GetBucketLocation",
    "s3:AbortMultipartUpload"
  ]
  # additional_bucket_policy = "{}"

  # --- CloudFront Access Logs ---
  cloudfront_access_logging_enabled = false

  # --- Geo Restriction ---
  # geo_restriction_type      = "none"  # none, whitelist, blacklist
  # geo_restriction_locations = []
}
