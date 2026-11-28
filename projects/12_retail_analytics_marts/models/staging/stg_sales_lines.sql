{{ config(description='Нормализованный слой строк заказов: типы, имена полей и базовые расчётные атрибуты.') }}

select
    trim(order_line_id) as order_line_id,
    trim(order_id) as order_id,
    order_ts::timestamp as order_ts,
    order_ts::date as order_date,
    trim(customer_id) as customer_id,
    trim(customer_name) as customer_name,
    trim(customer_segment) as customer_segment,
    trim(customer_city) as customer_city,
    trim(store_id) as store_id,
    trim(store_name) as store_name,
    trim(store_city) as store_city,
    trim(product_id) as product_id,
    trim(product_name) as product_name,
    trim(category) as category,
    trim(subcategory) as subcategory,
    quantity::integer as quantity,
    unit_price::numeric(12, 2) as unit_price,
    unit_cost::numeric(12, 2) as unit_cost,
    discount_pct::numeric(6, 4) as discount_pct,
    trim(payment_method) as payment_method,
    (quantity * unit_price)::numeric(14, 2) as gross_sales,

    (quantity * unit_price * discount_pct)::numeric(14, 2) as discount_amount,

    (
        (quantity * unit_price)::numeric(14, 2)
        -
        (quantity * unit_price * discount_pct)::numeric(14, 2)
    )::numeric(14, 2) as net_sales,
    (quantity * unit_cost)::numeric(14, 2) as cost_amount
from {{ source('raw', 'sales_lines') }}
