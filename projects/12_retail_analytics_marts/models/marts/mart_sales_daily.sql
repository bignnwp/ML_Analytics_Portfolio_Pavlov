{{ config(description='Ежедневная витрина продаж по магазину и товарной категории. Подходит для анализа динамики и структуры выручки.') }}

select
    f.date_key,
    f.order_date,
    f.store_id,
    st.store_name,
    st.city,
    p.category,
    count(distinct f.order_id) as orders_count,
    count(*) as order_lines_count,
    sum(f.quantity) as units_sold,
    sum(f.gross_sales)::numeric(16, 2) as gross_sales,
    sum(f.discount_amount)::numeric(16, 2) as discount_amount,
    sum(f.net_sales)::numeric(16, 2) as net_sales,
    sum(f.cost_amount)::numeric(16, 2) as cost_amount,
    sum(f.gross_profit)::numeric(16, 2) as gross_profit,
    (sum(f.net_sales) / nullif(count(distinct f.order_id), 0))::numeric(16, 2) as average_order_value,
    (sum(f.gross_profit) / nullif(sum(f.net_sales), 0) * 100)::numeric(8, 2) as gross_margin_pct
from {{ ref('fct_sales') }} f
left join {{ ref('dim_store') }} st on f.store_id = st.store_id
left join {{ ref('dim_product') }} p on f.product_id = p.product_id
group by f.date_key, f.order_date, f.store_id, st.store_name, st.city, p.category
