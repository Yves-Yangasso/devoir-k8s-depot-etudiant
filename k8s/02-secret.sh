#!/usr/bin/env bash
# Crée le Secret db-secret ; le mot de passe est lu au clavier, jamais écrit dans Git.
# « create » et non « apply » : apply recopierait le mot de passe dans une annotation.
set -euo pipefail
: "${NS:?Sourcez d’abord scripts/params.sh}"
read -rsp "Mot de passe PostgreSQL : " PW; echo
[ -n "$PW" ] || { echo "Mot de passe vide"; exit 1; }
kubectl -n "$NS" delete secret db-secret --ignore-not-found
kubectl -n "$NS" create secret generic db-secret \
  --from-literal=POSTGRES_USER=isi \
  --from-literal=POSTGRES_PASSWORD="$PW" \
  --from-literal=POSTGRES_DB="$DB_NAME"
