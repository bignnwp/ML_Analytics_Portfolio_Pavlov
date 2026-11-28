select order_line_id
from {{ ref('fct_sales') }}
where discount_pct < 0
   or discount_pct > 1
   or discount_amount > gross_sales
   or abs(discount_amount - gross_sales * discount_pct) > 0.01