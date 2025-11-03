-- example/test.sql

{{ config(
    materialized='table'
) }}

WITH sample_data AS (
    SELECT
        1 AS id,
        'Alice' AS name,
        '2023-01-01' AS signup_date,
        100.50 AS total_spent
    UNION ALL
    SELECT
        2 AS id,
        'Bob' AS name,
        '2023-02-15' AS signup_date,
        250.75 AS total_spent
    UNION ALL
    SELECT
        3 AS id,
        'Charlie' AS name,
        '2023-03-20' AS signup_date,
        175.30 AS total_spent
    UNION ALL
    SELECT
        4 AS id,
        'Diana' AS name,
        '2023-04-25' AS signup_date,
        320.00 AS total_spent
)

SELECT
    id,
    name,
    signup_date,
    total_spent
FROM
    sample_data
