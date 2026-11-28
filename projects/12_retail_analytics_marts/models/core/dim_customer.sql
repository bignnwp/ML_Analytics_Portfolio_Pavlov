{{ config(description='Измерение клиентов. Один ряд на customer_id; атрибуты берутся из стабильного справочника в исходной выгрузке.') }}

select
    customer_id,
    max(customer_name) as customer_name,
    max(customer_segment) as customer_segment,
    max(customer_city) as customer_city
from {{ ref('stg_sales_lines') }}
group by customer_id
