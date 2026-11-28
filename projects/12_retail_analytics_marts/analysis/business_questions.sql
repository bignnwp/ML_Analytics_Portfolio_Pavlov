-- 1. Динамика ежедневной выручки по магазинам
select order_date, store_name, sum(net_sales) as revenue
from marts.mart_sales_daily
group by order_date, store_name
order by order_date, store_name;

-- 2. Категории с высокой выручкой, но низкой маржинальностью
select category, sum(net_sales) as revenue, sum(gross_profit) as gross_profit,
       (sum(gross_profit) / nullif(sum(net_sales), 0) * 100)::numeric(8, 2) as margin_pct
from marts.mart_sales_daily
group by category
order by revenue desc;

-- 3. Клиенты, требующие внимания: покупки были, но давно
select customer_id, customer_name, customer_city, lifetime_orders,
       lifetime_net_sales, recency_days, activity_segment
from marts.mart_customer_360
where activity_segment in ('Требует внимания', 'Риск оттока')
order by lifetime_net_sales desc
limit 100;

-- 4. Товары-лидеры по выручке внутри категории
select category, product_name, net_sales, gross_profit,
       gross_margin_pct, category_revenue_share_pct, revenue_rank_in_category
from marts.mart_product_performance
where revenue_rank_in_category <= 5
order by category, revenue_rank_in_category;

-- 5. Сравнение магазинов по месяцам
select month_start, store_name, city, net_sales, gross_profit,
       orders_count, average_order_value, gross_margin_pct
from marts.mart_store_monthly
order by month_start, net_sales desc;
