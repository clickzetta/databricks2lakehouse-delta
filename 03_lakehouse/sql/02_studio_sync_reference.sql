-- Path B: Studio Built-in Databricks Sync (all table types)
-- Configure in Studio UI: 数据集成 → 新建同步任务 → 选择 Databricks 数据源
-- Or via cz-cli (see setup_sync.sh)
--
-- Verified table types (9 tasks, all SUCCESS, rows 100% consistent):
--   Managed Delta    ✅  customers_managed    → delta_migration.customers_managed
--   External Delta   ✅  customers_external   → delta_migration.customers_external
--   Parquet          ✅  products_parquet     → delta_migration.products_parquet
--   CSV              ✅  suppliers_csv        → delta_migration.suppliers_csv
--   JSON             ✅  product_reviews_json → delta_migration.product_reviews_json
--   Managed Iceberg  ✅  shipments_iceberg    → delta_migration.shipments_iceberg
--   View             ✅  customer_orders_view → delta_migration.customer_orders_view

-- After sync: verify row counts
SELECT 'customers_managed'    AS table_name, COUNT(*) AS rows FROM delta_migration.customers_managed    UNION ALL
SELECT 'customers_external',                 COUNT(*)        FROM delta_migration.customers_external   UNION ALL
SELECT 'products_parquet',                   COUNT(*)        FROM delta_migration.products_parquet     UNION ALL
SELECT 'suppliers_csv',                      COUNT(*)        FROM delta_migration.suppliers_csv        UNION ALL
SELECT 'shipments_iceberg',                  COUNT(*)        FROM delta_migration.shipments_iceberg    UNION ALL
SELECT 'customer_orders_view',               COUNT(*)        FROM delta_migration.customer_orders_view
ORDER BY table_name;
