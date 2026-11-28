#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[rds_setup] Starting RDS database bootstrap..."

# --- REQUIRED ENV VARS (fail fast if missing) ---
: "${AWS_PROFILE:?Missing AWS_PROFILE}"
: "${AWS_REGION:?Missing AWS_REGION}"
: "${RDS_MASTER_SECRET_ARN:?Missing RDS_MASTER_SECRET_ARN}"
: "${DB_ADDRESS:?Missing DB_ADDRESS}"
: "${DATABASE_USER:?Missing DATABASE_USER}"
: "${DATABASE_SUB_USER:?Missing DATABASE_SUB_USER}"
: "${DATABASE_NAME:?Missing DATABASE_NAME}"

echo "[rds_setup] Fetching master password from Secrets Manager..."

SECRET_JSON=$(aws secretsmanager get-secret-value \
  --profile "$AWS_PROFILE" \
  --secret-id "$RDS_MASTER_SECRET_ARN" \
  --region "$AWS_REGION" \
  --query SecretString \
  --output text)

export PGPASSWORD
PGPASSWORD=$(echo "$SECRET_JSON" | jq -r .password)

PSQL_CONN="host=$DB_ADDRESS port=5432 user=$DATABASE_USER dbname=$DATABASE_NAME sslmode=require"

# Order matters and is not alphabetical: auth_setup grants on the schemas schema_setup
# creates, so the list is explicit rather than a glob over sql/.
for sql_file in schema_setup auth_setup; do
  echo "[rds_setup] Running $sql_file.sql..."
  psql "$PSQL_CONN" -v ON_ERROR_STOP=1 \
    -v db_user="$DATABASE_USER" \
    -v db_sub_user="$DATABASE_SUB_USER" \
    -v db_name="$DATABASE_NAME" \
    -f "$SCRIPT_DIR/sql/$sql_file.sql"
done

echo "[rds_setup] Database bootstrap completed successfully."
