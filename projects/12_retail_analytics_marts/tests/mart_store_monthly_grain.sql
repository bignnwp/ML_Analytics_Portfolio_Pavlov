-- Проверка зерна месячной витрины: одна строка на месяц и магазин.
select month_start, store_id
from {{ ref('mart_store_monthly') }}
group by month_start, store_id
having count(*) > 1
