-- One row per customer with lifetime order summary.
select
    customer_id,
    count(*) as total_orders,
    sum(is_returned) as returned_orders,
    min(order_date) as first_order_date,
    max(order_date) as last_order_date,
    round(sum(gross_amount), 2) as gross_sales,
    round(sum(net_amount), 2) as net_sales,
    sum(net_quantity) as units_sold_net
from {{ ref('stg_retail_orders') }}
group by customer_id
