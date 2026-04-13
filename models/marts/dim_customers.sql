select
    customer_id,
    c_customer_id,
    c_first_name,
    c_last_name,
    c_birth_country,
    c_email_address
from {{ ref('stg_customers') }}