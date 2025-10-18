#!/usr/bin/env bash
set -euo pipefail

# Load environment variables from .env (if using)
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

# Default environment to dev if not set
ENV="${1:-dev}"

EXCLUSIONS=(--exclude "*auth*" --exclude "*graphql*" --exclude "*pgbouncer*" --exclude "*realtime*" --exclude "*storage*" --exclude "*vault*")

# Helper: verify that an environment variable is set
require_var() {
  local var_name="$1"
  if [ -z "${!var_name:-}" ]; then
    echo "❌ Error: Required environment variable '$var_name' is not set."
    exit 1
  fi
}

if [ "$ENV" = "prod" ]; then
  echo "⚠️  You are about to apply schema to the PRODUCTION database."
  require_var "PROD_DB_PASSWORD"

  read -p "Are you sure you want to continue? (yes/no): " CONFIRM1
  if [ "$CONFIRM1" != "yes" ]; then
    echo "Aborted."
    exit 1
  fi
  read -p "Really sure? This will modify production data. (yes/no): " CONFIRM2
  if [ "$CONFIRM2" != "yes" ]; then
    echo "Aborted."
    exit 1
  fi
else
  require_var "DEV_DB_PASSWORD"
fi

# Apply the schema via Atlas (Atlas handles the URL & dir from atlas.hcl)
echo "Applying schema to '$ENV'..."
atlas schema apply --env "$ENV" "${EXCLUSIONS[@]}"

echo "✅ Schema application completed for $ENV."

