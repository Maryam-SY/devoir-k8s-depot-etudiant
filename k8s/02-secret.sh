#!/usr/bin/env bash
set -euo pipefail

: "${NS:?Sourcez d'abord scripts/params.sh}"
: "${DB_NAME:?Sourcez d'abord scripts/params.sh}"

read -r -s -p "Mot de passe PostgreSQL : " PG_PASS
echo

[ -n "$PG_PASS" ] || { echo "Mot de passe vide"; exit 1; }

kubectl -n "$NS" create secret generic db-secret \
  --from-literal=POSTGRES_USER=isi \
  --from-literal=POSTGRES_PASSWORD="$PG_PASS" \
  --from-literal=POSTGRES_DB="$DB_NAME" \
  --dry-run=client -o yaml | kubectl apply -f -

unset PG_PASS
