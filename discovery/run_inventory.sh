#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="discovery/output"
mkdir -p "$OUT_DIR"

# Local Docker MySQL exposed on host port 3307 (per your setup)
MYSQL_HOST="127.0.0.1"
MYSQL_PORT="3307"
MYSQL_USER="petclinic"
MYSQL_PWD="petclinicpass"

export MYSQL_PWD

# Tables inventory (CSV)
mysql -h "$MYSQL_HOST" -P "$MYSQL_PORT" -u "$MYSQL_USER" \
  --batch --raw --silent -e "
SELECT table_schema,table_name,engine,table_rows
FROM information_schema.tables
WHERE table_schema='petclinic'
ORDER BY table_name;" \
  | sed 's/\t/,/g' > "$OUT_DIR/database_inventory_tables.csv"

# Triggers inventory (CSV)
mysql -h "$MYSQL_HOST" -P "$MYSQL_PORT" -u "$MYSQL_USER" \
  --batch --raw --silent -e "
SELECT trigger_schema,trigger_name,event_object_table,action_timing,event_manipulation
FROM information_schema.triggers
WHERE trigger_schema='petclinic'
ORDER BY trigger_name;" \
  | sed 's/\t/,/g' > "$OUT_DIR/database_inventory_triggers.csv"

echo "Inventory written to $OUT_DIR/"
