-- Fact table: one row per order, ready for BI tools.
select
    order_id,
    order_date,
    customer_id,
    product_id,
    product_name,
    channel,
    store_city,
    quantity,
    unit_price,
    gross_amount,
    is_returned,
    net_amount,
    net_quantity
from {{ ref('stg_retail_orders') }}
