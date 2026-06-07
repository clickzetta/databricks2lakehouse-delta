-- Path A: Federated Read (External Delta only — data stays in Databricks)
-- Prerequisite: CREATE CATALOG CONNECTION + CREATE EXTERNAL CATALOG
-- Reference: databricks-external-catalog-practice.md

-- Step 1: Create connection (one-time setup)
CREATE CATALOG CONNECTION IF NOT EXISTS databricks_conn
TYPE = DATABRICKS_UNITY_CATALOG
PROPERTIES (
    'host' = 'https://dbc-xxxx.cloud.databricks.com',
    'token' = '{{ env_var("DATABRICKS_TOKEN") }}',
    'catalog' = 'workspace'
);

-- Step 2: Create External Catalog
CREATE EXTERNAL CATALOG IF NOT EXISTS databricks_new_catalog
USING CONNECTION databricks_conn;

-- Step 3: Federated query — reads live from Databricks, no data copy
SELECT * FROM databricks_new_catalog.table_types_demo.customers_external;
SELECT * FROM databricks_new_catalog.table_types_demo.orders_external;
SELECT * FROM databricks_new_catalog.table_types_demo.inventory_delta;

-- Step 4: CTAS — materialize into Lakehouse native table (optional)
CREATE TABLE IF NOT EXISTS delta_migration.customers AS
SELECT * FROM databricks_new_catalog.table_types_demo.customers_external;

-- Limitation: ONLY External Delta tables support federated read
-- Managed / Parquet / CSV / JSON / Iceberg / View → use Studio sync (Path B)
