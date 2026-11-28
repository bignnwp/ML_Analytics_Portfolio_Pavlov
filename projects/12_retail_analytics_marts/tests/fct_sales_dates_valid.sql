select order_line_id
from {{ ref('fct_sales') }}
where order_date <> order_ts::date
   or date_key <> to_char(order_date, 'YYYYMMDD')::integer
   or order_date > current_date