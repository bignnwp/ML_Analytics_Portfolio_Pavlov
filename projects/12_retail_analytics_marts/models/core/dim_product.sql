{{ config(description='Измерение товаров с категорией и подкатегорией.') }}

select
    product_id,
    max(product_name) as product_name,
    max(category) as category,
    max(subcategory) as subcategory,
    max(unit_cost) as standard_unit_cost
from {{ ref('stg_sales_lines') }}
group by product_id
