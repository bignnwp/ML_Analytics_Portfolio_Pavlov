{{ config(description='Клиентская витрина 360: история покупок, давность, частота, денежная ценность и сегмент по квартилям выручки.') }}

with customer_metrics as (
    select
        customer_id,
        count(distinct order_id) as lifetime_orders,
        sum(quantity) as lifetime_units,
        sum(net_sales)::numeric(16, 2) as lifetime_net_sales,
        sum(gross_profit)::numeric(16, 2) as lifetime_gross_profit,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        (sum(net_sales) / nullif(count(distinct order_id), 0))::numeric(16, 2) as average_order_value
    from {{ ref('fct_sales') }}
    group by customer_id
), snapshot as (
    select max(order_date) as snapshot_date from {{ ref('fct_sales') }}
), ranked as (
    select
        m.*,
        s.snapshot_date,
        (s.snapshot_date - m.last_order_date)::integer as recency_days,
        ntile(4) over (order by m.lifetime_net_sales desc) as value_quartile
    from customer_metrics m
    cross join snapshot s
)
select
    r.customer_id,
    c.customer_name,
    c.customer_segment,
    c.customer_city,
    r.snapshot_date,
    r.first_order_date,
    r.last_order_date,
    r.recency_days,
    r.lifetime_orders,
    r.lifetime_units,
    r.lifetime_net_sales,
    r.lifetime_gross_profit,
    r.average_order_value,
    case
        when r.lifetime_orders = 1 then 'Разовый'
        when r.recency_days <= 30 then 'Активный'
        when r.recency_days <= 90 then 'Требует внимания'
        else 'Риск оттока'
    end as activity_segment,
    case r.value_quartile
        when 1 then 'Высокая ценность'
        when 2 then 'Выше средней'
        when 3 then 'Средняя'
        else 'Низкая ценность'
    end as value_segment
from ranked r
left join {{ ref('dim_customer') }} c on r.customer_id = c.customer_id
