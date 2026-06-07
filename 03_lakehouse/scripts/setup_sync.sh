#!/bin/bash
# Create Studio Databricks sync tasks via cz-cli
# Maps to: Studio UI → 数据集成 → Databricks 同步任务
#
# Prerequisites:
#   - Databricks datasource configured: cz-cli datasource list
#   - Target schemas created

PROFILE=${PROFILE:-aws_singapore_prod}
DATABRICKS_DS="qiliang_databricks"   # datasource name, from cz-cli datasource list
TARGET_SCHEMA="delta_migration"

echo "Note: Studio sync tasks are primarily configured via UI."
echo "This script documents the equivalent cz-cli approach."
echo ""
echo "Datasource: $DATABRICKS_DS"
echo "Target: $TARGET_SCHEMA"
echo ""
echo "For each table, create a FULL_INCREMENTAL task:"
echo "  cz-cli task create <name> --type FULL_INCREMENTAL --profile $PROFILE"
echo ""
echo "Tables to sync:"
echo "  workspace.table_types_demo.customers_managed    → $TARGET_SCHEMA.customers_managed"
echo "  workspace.table_types_demo.products_parquet     → $TARGET_SCHEMA.products_parquet"
echo "  workspace.table_types_demo.suppliers_csv        → $TARGET_SCHEMA.suppliers_csv"
echo "  workspace.table_types_demo.shipments_iceberg    → $TARGET_SCHEMA.shipments_iceberg"
echo "  workspace.table_types_demo.customer_orders_view → $TARGET_SCHEMA.customer_orders_view"
