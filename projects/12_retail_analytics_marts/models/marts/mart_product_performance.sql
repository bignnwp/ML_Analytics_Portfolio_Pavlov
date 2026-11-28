{{ config(description='Товарная витрина: продажи, прибыльность, скидки, доля выручки в категории и позиция товара.') }}

with product_metrics as (
    select
        p.product_id,
        p.product_name,
        p.category,
        p.subcategory,
        count(distinct f.order_id) as orders_count,
        sum(f.quantity) as units_sold,
        sum(f.net_sales)::numeric(16, 2) as net_sales,
        sum(f.gross_profit)::numeric(16, 2) as gross_profit,
        avg(f.discount_pct * 100)::numeric(8, 2) as average_discount_pct,
        (sum(f.gross_profit) / nullif(sum(f.net_sales), 0) * 100)::numeric(8, 2) as gross_margin_pct
    from {{ ref('fct_sales') }} f
    join {{ ref('dim_product') }} p on f.product_id = p.product_id
    group by p.product_id, p.product_name, p.category, p.subcategory
)
select
    m.*,
    rank() over (partition by category order by net_sales desc) as revenue_rank_in_category,
    (net_sales / nullif(sum(net_sales) over (partition by category), 0) * 100)::numeric(8, 2) as category_revenue_share_pct
from product_metrics m
