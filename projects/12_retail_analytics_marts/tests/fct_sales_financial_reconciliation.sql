-- Тест должен вернуть 0 строк: выручка после скидки = валовая сумма - скидка.
select order_line_id
from {{ ref('fct_sales') }}
where abs(net_sales - (gross_sales - discount_amount)) > 0.01
   or abs(gross_profit - (net_sales - cost_amount)) > 0.01
