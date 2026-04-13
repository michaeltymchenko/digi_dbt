{{ config(
    materialized='incremental'
) }}

select
    ss_sold_date_sk,
    ss_customer_sk as customer_id,
    ss_quantity,
    ss_net_paid,
    ss_sales_price
from {{ tpcds_table('STORE_SALES') }}
{{ incremental_filter('ss_sold_date_sk') }}
limit 100