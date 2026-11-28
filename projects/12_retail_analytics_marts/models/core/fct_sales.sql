{{ config(description='Факт продаж. Зерно — одна строка на товарную позицию заказа; денежные показатели рассчитаны на уровне строки.') }}

select
    s.order_line_id,
    s.order_id,
    d.date_key,
    s.order_ts,
    s.order_date,
    s.customer_id,
    s.product_id,
    s.store_id,
    s.payment_method as payment_method_key,
    s.quantity,
    s.unit_price,
    s.unit_cost,
    s.discount_pct,
    s.gross_sales,
    s.discount_amount,
    s.net_sales,
    s.cost_amount,
    (s.net_sales - s.cost_amount)::numeric(14, 2) as gross_profit,
    case when s.net_sales = 0 then null
         else ((s.net_sales - s.cost_amount) / s.net_sales * 100)::numeric(8, 2)
    end as gross_margin_pct
from {{ ref('stg_sales_lines') }} s
left join {{ ref('dim_date') }} d
    on s.order_date = d.date_day
left join {{ ref('dim_customer') }} c
    on s.customer_id = c.customer_id
left join {{ ref('dim_product') }} p
    on s.product_id = p.product_id
left join {{ ref('dim_store') }} st
    on s.store_id = st.store_id
left join {{ ref('dim_payment_method') }} pm
    on s.payment_method = pm.payment_method_key
