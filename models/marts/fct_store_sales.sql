select
    ss_sold_date_sk,
    customer_id,
    ss_quantity,
    ss_net_paid,
    ss_sales_price
from {{ ref('stg_store_sales') }}