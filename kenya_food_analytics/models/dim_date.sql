{{ config(materialized='table') }}

select 
    datum as date_key,
    extract(year from datum)::int as year,
    extract(month from datum)::int as month,
    to_char(datum, 'Month') as month_name,
    extract(quarter from datum)::int as quarter
from (
    select generate_series(
        '2006-01-01'::date, 
        '2026-12-31'::date, 
        '1 month'::interval
    )::date as datum
) sub