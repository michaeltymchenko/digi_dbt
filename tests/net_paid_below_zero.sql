select *
from {{ tpcds_table('STORE_SALES') }}
where ss_net_paid < 0