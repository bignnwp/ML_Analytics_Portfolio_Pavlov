-- Тест должен вернуть 0 строк: количество и денежные суммы не могут быть отрицательными.
select order_line_id
from {{ ref('fct_sales') }}
where quantity <= 0
   or gross_sales < 0
   or discount_amount < 0
   or net_sales < 0
   or cost_amount < 0
