-- Проверка зерна ежедневной витрины: одна строка на дату, магазин и категорию.
select date_key, store_id, category
from {{ ref('mart_sales_daily') }}
group by date_key, store_id, category
having count(*) > 1
