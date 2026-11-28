{{ config(description='Справочник способов оплаты.') }}

select distinct
    payment_method as payment_method_key,
    payment_method
from {{ ref('stg_sales_lines') }}
