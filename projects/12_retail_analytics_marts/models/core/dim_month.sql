SELECT DISTINCT
    DATE_TRUNC('month', date_day)::date AS month_start,
    year,
    quarter,
    month,
    month_name,
    CONCAT(
        year,
        '-',
        LPAD(month::text, 2, '0')
    ) AS year_month
FROM {{ ref('dim_date') }}
WHERE date_day = DATE_TRUNC('month', date_day)::date