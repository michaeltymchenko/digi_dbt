{{ config(
    materialized='incremental',
    unique_key='customer_id'
) }}

with source as (
    select * from {{ tpcds_table('CUSTOMER') }}
    {{ deduplicate('c_customer_sk') }}
)

select
    c_customer_sk as customer_id,
    c_customer_id,
    c_first_name,
    c_last_name,
    c_birth_country,
    c_email_address
from source
limit 100