{{ config(description='Измерение магазинов и их географического расположения.') }}

select
    store_id,
    max(store_name) as store_name,
    max(store_city) as city
from {{ ref('stg_sales_lines') }}
group by store_id
