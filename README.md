# dbt + Snowflake Retail Analytics

Analytics engineering project using dbt models designed for Snowflake, validated locally with the DuckDB adapter.

## Honest status
- dbt project structure, models, macros, seeds, tests, and analyses are complete.
- Validated locally on Dec 18, 2026 with dbt-duckdb: dbt seed, dbt run (5 models), and dbt test (19 tests) all passed.
- Not yet run on a live Snowflake account. profiles.yml.example has the Snowflake target ready - add account details through environment variables, then run the same commands with --target snowflake_dev.

## Architecture
- seeds/retail_orders.csv - raw synthetic retail orders, 200 rows
- models/staging/stg_retail_orders.sql - cleaned, typed orders with gross and net amounts
- models/marts/dim_customers.sql - one row per customer, 102 customers
- models/marts/fct_orders.sql - order fact table, 200 rows
- models/marts/agg_sales_by_city.sql - sales by Texas store city
- models/marts/agg_sales_by_month.sql - sales by month
- models/schema.yml - unique, not_null, accepted_values, and relationships tests
- tests/assert_net_not_above_gross.sql - singular data quality test
- macros/month_key.sql - Snowflake and DuckDB compatible month key
- analyses/ - top products and channel performance queries

## KPIs from the validated run
- Total orders: 200
- Gross sales: $34,565.00
- Net sales after returns: $30,105.60
- Returned orders: 23 (11.5%)
- Units sold net: 440
- Unique customers: 102
- Top city: San Antonio, $10,488.69 net sales

## How to run locally
```bash
pip install dbt-duckdb
cp profiles.yml.example profiles.yml
dbt seed --profiles-dir . --target local_duckdb
dbt run --profiles-dir . --target local_duckdb
dbt test --profiles-dir . --target local_duckdb
python src/run_local_validation.py
```

## How to run on Snowflake
Set SNOWFLAKE_ACCOUNT, SNOWFLAKE_USER, and SNOWFLAKE_PASSWORD environment variables, install dbt-snowflake, then:
```bash
dbt seed --profiles-dir . --target snowflake_dev
dbt run --profiles-dir . --target snowflake_dev
dbt test --profiles-dir . --target snowflake_dev
```

## CI
GitHub Actions runs dbt seed, run, and test on DuckDB for every push, so the models stay validated without a Snowflake account in CI.

## Interview explanation
I built a dbt project with staging and marts layers for Snowflake. Raw orders land as a seed or source table, staging cleans and types them, and marts build a customer dimension, an order fact table, and city and month aggregates. Schema tests check uniqueness, not-null, accepted values, and relationships, and CI runs the full dbt build on DuckDB on every push.
