# Databricks Delta Tables → ClickZetta Lakehouse Migration

Migrate Databricks tables (Delta, Parquet, CSV, JSON, Iceberg, View) to ClickZetta Lakehouse via two paths. **All 7 table types verified.**

## Two Migration Paths

| Path | What it does | Supported types | When to use |
|---|---|---|---|
| **A. Federated Read** | Query Databricks live, no data copy | External Delta only | Validation, read-only access |
| **B. Studio Sync** | Copy tables into Lakehouse native format | All 7 types ✅ | Full migration |

## Path A: Federated Read (External Delta only)

```sql
-- Lakehouse queries Databricks directly — data stays in Databricks
SELECT * FROM databricks_new_catalog.table_types_demo.customers_external;

-- Optional: materialize into Lakehouse
CREATE TABLE delta_migration.customers AS
SELECT * FROM databricks_new_catalog.table_types_demo.customers_external;
```

## Path B: Studio Built-in Sync (all types)

Configure in Studio UI: 数据集成 → New sync task → Select Databricks source → Choose table → Set target schema.

## Compatibility Matrix

| Table Type | Federated Read | Studio Sync | Notes |
|---|:---:|:---:|---|
| External Delta | ✅ | ✅ | Federated preferred (no copy) |
| Managed Delta | ❌ | ✅ | Studio sync required |
| Parquet external | ❌ | ✅ | — |
| CSV external | ❌ | ✅ | — |
| JSON external | ❌ | ✅ | — |
| Managed Iceberg | ❌ | ✅ | — |
| View | ❌ | ✅ | Materialized as table |

## Structure

```
├── 01_source/sql/             ← Databricks table creation scripts
├── 03_lakehouse/sql/          ← Federated read + post-sync queries
├── 03_lakehouse/scripts/      ← Studio sync task setup reference
└── .env.example
```

## Related

- [Databricks → 云器 Lakehouse 迁移评估系列](https://github.com/clickzetta/Databricks-vs-Lakehouse)
