SELECT DISTINCT
    category
FROM {{ ref('dim_product') }}
WHERE category IS NOT NULL