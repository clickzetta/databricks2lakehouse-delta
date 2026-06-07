-- Databricks: create demo tables (table_types_demo schema)
-- Run in Databricks SQL Editor or Notebook

USE CATALOG workspace;
CREATE SCHEMA IF NOT EXISTS table_types_demo;

-- 1. External Delta table (can be federated-read from Lakehouse)
CREATE TABLE IF NOT EXISTS table_types_demo.customers_external
USING DELTA
LOCATION 's3://your-bucket/customers/'
AS SELECT * FROM VALUES
  (1,'Alice','alice@example.com','US',100),
  (2,'Bob','bob@example.com','UK',200),
  (3,'Carol','carol@example.com','SG',150)
  AS t(id, name, email, country, loyalty_points);

-- 2. Managed Delta table (NOT federated-read, use Studio sync)
CREATE TABLE IF NOT EXISTS table_types_demo.customers_managed
AS SELECT * FROM table_types_demo.customers_external;

-- 3. Parquet external table
CREATE TABLE IF NOT EXISTS table_types_demo.products_parquet
USING PARQUET LOCATION 's3://your-bucket/products/'
AS SELECT * FROM VALUES
  (1,'Widget A','Electronics',29.99),
  (2,'Widget B','Electronics',49.99),
  (3,'Service X','Services',99.99)
  AS t(id, name, category, price);

-- 4. CSV external table
CREATE TABLE IF NOT EXISTS table_types_demo.suppliers_csv
USING CSV OPTIONS ('header'='true') LOCATION 's3://your-bucket/suppliers/'
AS SELECT * FROM VALUES
  (1,'Supplier A','contact_a@supplier.com'),
  (2,'Supplier B','contact_b@supplier.com')
  AS t(id, name, contact_email);

-- 5. Managed Iceberg table
CREATE TABLE IF NOT EXISTS table_types_demo.shipments_iceberg
USING ICEBERG
AS SELECT * FROM VALUES
  (1001,'2024-01-15',1,'DELIVERED'),
  (1002,'2024-01-16',2,'TRANSIT'),
  (1003,'2024-01-17',3,'PENDING')
  AS t(shipment_id, ship_date, supplier_id, status);

-- 6. View
CREATE VIEW IF NOT EXISTS table_types_demo.customer_orders_view AS
SELECT c.id, c.name, c.country, COUNT(1) AS order_count
FROM table_types_demo.customers_external c
GROUP BY c.id, c.name, c.country;

-- Enable Delta features for testing
ALTER TABLE table_types_demo.customers_external
  SET TBLPROPERTIES ('delta.enableDeletionVectors' = 'true');
