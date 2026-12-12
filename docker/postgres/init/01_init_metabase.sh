#!/usr/bin/env bash
set -euo pipefail

psql -v ON_ERROR_STOP=1 \
  --username "$POSTGRES_USER" \
  --dbname "$POSTGRES_DB" \
  -v mb_user="$MB_DB_USER" \
  -v mb_pass="$MB_DB_PASS" \
  -v mb_db="${MB_DB_DBNAME:-metabase}" <<-'EOSQL'
    CREATE USER :"mb_user" WITH PASSWORD :'mb_pass';
    CREATE DATABASE :"mb_db" OWNER :"mb_user";
EOSQL