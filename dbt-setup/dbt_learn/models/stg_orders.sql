{{ config(materialized='view') }}

select
    order_id,
    truck_id,
    location_id,
    customer_id,
    discount_id,
    shift_id,
    shift_start_time,
    shift_end_time,
    order_channel,
    order_ts::date as order_date,
    served_ts,
    order_currency,
    order_amount,
    try_cast(order_tax_amount as number(38,4)) as order_tax_amount,
    try_cast(order_discount_amount as number(38,4)) as order_discount_amount,
    order_total
from {{ source('tasty_bytes', 'order_header') }}




