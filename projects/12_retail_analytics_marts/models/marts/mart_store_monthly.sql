{{ config(description='Месячная витрина эффективности магазинов для сравнения торговых точек и динамики.') }}

select
    date_trunc('month', f.order_date)::date as month_start,
    f.store_id,
    st.store_name,
    st.city,
    count(distinct f.order_id) as orders_count,
    sum(f.quantity) as units_sold,
    sum(f.net_sales)::numeric(16, 2) as net_sales,
    sum(f.gross_profit)::numeric(16, 2) as gross_profit,
    (sum(f.net_sales) / nullif(count(distinct f.order_id), 0))::numeric(16, 2) as average_order_value,
    (sum(f.gross_profit) / nullif(sum(f.net_sales), 0) * 100)::numeric(8, 2) as gross_margin_pct
from {{ ref('fct_sales') }} f
left join {{ ref('dim_store') }} st on f.store_id = st.store_id
group by date_trunc('month', f.order_date)::date, f.store_id, st.store_name, st.city
