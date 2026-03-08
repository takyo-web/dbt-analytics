{{ config(materialized='table') }}

with raw_data as (
    select * 
    from `spherical-realm-277707.sample_superstore.sample_superstore`
    limit 10
)

select
    *,
    current_timestamp() as processed_at
from raw_data