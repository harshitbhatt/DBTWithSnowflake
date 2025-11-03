{{ config(materialized='view') }}

-- Reference the first model (test.sql)
WITH base AS (
    SELECT * FROM {{ ref('test') }}
)

SELECT
    id,
    name,
    signup_date,
    total_spent,
    'USD' AS currency  -- Add a static column for currency
FROM
    base
