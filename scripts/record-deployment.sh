#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 3 ]]; then
    echo "Usage: $0 <image_tag> <environment> <status>"
    exit 1
fi

IMAGE_TAG="$1"
ENVIRONMENT="$2"
STATUS="$3"

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

POSTGRES_PASSWORD="$(sed -n 's|^DATABASE_URL=postgresql+psycopg://[^:]*:\([^@]*\)@.*|\1|p' .env)"

if [[ -z "$POSTGRES_PASSWORD" ]]; then
    echo "Error: Could not read database password."
    exit 1
fi

POSTGRES_PASSWORD="$POSTGRES_PASSWORD" docker compose exec -T postgres \
    psql -v ON_ERROR_STOP=1 \
    -U nimbusops_user \
    -d nimbusops_db \
    -v image_tag="$IMAGE_TAG" \
    -v environment="$ENVIRONMENT" \
    -v status="$STATUS" \
    -f - <<'SQL'
INSERT INTO deployment_history (image_tag, environment, status)
VALUES (:'image_tag', :'environment', :'status');
SQL

echo "Deployment record saved successfully."
