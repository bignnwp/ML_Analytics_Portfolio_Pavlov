select f.order_line_id
from {{ ref('fct_sales') }} f
join {{ ref('dim_date') }} d
  on f.date_key = d.date_key
where f.order_date <> d.date_day