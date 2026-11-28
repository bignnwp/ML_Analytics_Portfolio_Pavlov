{{ config(description='Календарное измерение с атрибутами дня, недели, месяца и квартала.') }}

with bounds as (
    select min(order_date) as min_date, max(order_date) as max_date
    from {{ ref('stg_sales_lines') }}
), calendar as (
    select generate_series(min_date, max_date, interval '1 day')::date as date_day
    from bounds
)
select
    to_char(date_day, 'YYYYMMDD')::integer as date_key,
    date_day,
    extract(year from date_day)::integer as year,
    extract(quarter from date_day)::integer as quarter,
    extract(month from date_day)::integer as month,
    to_char(date_day, 'TMMonth') as month_name,
    extract(week from date_day)::integer as week_of_year,
    extract(isodow from date_day)::integer as day_of_week_number,
    to_char(date_day, 'TMDay') as day_name,
    (extract(isodow from date_day) in (6, 7)) as is_weekend
from calendar
