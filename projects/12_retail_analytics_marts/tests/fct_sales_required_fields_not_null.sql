select order_line_id
from {{ ref('fct_sales') }}
where order_ts is null
   or order_date is null
   or unit_price is null
   or unit_cost is null
   or discount_pct is null
   or gross_sales is null
   or discount_amount is null
   or cost_amount is null
   or gross_profit is null
   or gross_margin_pct is null