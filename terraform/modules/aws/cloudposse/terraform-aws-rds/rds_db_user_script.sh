#!/usr/bin/env bash
set -euo pipefail

echo "[bootstrap_iam_db_user] Starting IAM DB bootstrap..."

# --- REQUIRED ENV VARS (fail fast if missing) ---
: "${AWS_PROFILE:?Missing AWS_PROFILE}"
: "${AWS_REGION:?Missing AWS_REGION}"
: "${RDS_MASTER_SECRET_ARN:?Missing RDS_MASTER_SECRET_ARN}"
: "${DB_ADDRESS:?Missing DB_ADDRESS}"
: "${DATABASE_USER:?Missing DATABASE_USER}"
: "${DATABASE_SUB_USER:?Missing DATABASE_SUB_USER}"
: "${DATABASE_NAME:?Missing DATABASE_NAME}"

echo "[bootstrap_iam_db_user] Fetching master password from Secrets Manager..."

SECRET_JSON=$(aws secretsmanager get-secret-value \
  --profile "$AWS_PROFILE" \
  --secret-id "$RDS_MASTER_SECRET_ARN" \
  --region "$AWS_REGION" \
  --query SecretString \
  --output text)

export PGPASSWORD
PGPASSWORD=$(echo "$SECRET_JSON" | jq -r .password)

PSQL_CONN="host=$DB_ADDRESS port=5432 user=$DATABASE_USER dbname=$DATABASE_NAME sslmode=require"

echo "[bootstrap_iam_db_user] Connecting and creating IAM DB user if needed..."

psql "$PSQL_CONN" <<SQL
DO \$\$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = '$DATABASE_SUB_USER') THEN
    CREATE ROLE $DATABASE_SUB_USER WITH LOGIN;
  END IF;

  GRANT rds_iam TO $DATABASE_SUB_USER;
  GRANT CONNECT ON DATABASE ${DATABASE_NAME} TO $DATABASE_SUB_USER;

  GRANT USAGE ON SCHEMA public TO $DATABASE_SUB_USER;
  GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO $DATABASE_SUB_USER;
END
\$\$;
SQL

echo "[bootstrap_iam_db_user] IAM DB user bootstrap completed successfully."
