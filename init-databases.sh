#!/bin/bash
set -e

DATABASES="stockpro_auth_db stockpro_product_db stockpro_warehouse_db
           stockpro_purchase_db stockpro_supplier_db stockpro_movement_db
           stockpro_alert_db stockpro_report_db"

for db in $DATABASES; do
    psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" <<-EOSQL
        SELECT 'CREATE DATABASE $db'
        WHERE NOT EXISTS (
            SELECT FROM pg_database WHERE datname = '$db'
        )\gexec
EOSQL
done

echo "All StockPro databases created successfully."
