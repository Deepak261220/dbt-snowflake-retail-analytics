-- Staging: one row per order, typed and cleaned from the raw seed/source.
with source as (
    select * from {{ ref('retail_orders') }}
),
renamed as (
    select
        order_id,
        cast(order_date as date) as order_date,
        customer_id,
        product_id,
        product_name,
        cast(quantity as integer) as quantity,
        cast(unit_price as decimal(10, 2)) as unit_price,
        cast(order_total as decimal(10, 2)) as gross_amount,
        lower(channel) as channel,
        store_city,
        cast(is_returned as integer) as is_returned,
        case when is_returned = 1 then 0 else cast(order_total as decimal(10, 2)) end as net_amount,
        case when is_returned = 1 then 0 else cast(quantity as integer) end as net_quantity
    from source
)
select * from renamed
