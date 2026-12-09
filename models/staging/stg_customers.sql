select
     CUSTOMER_ID,
     trim(CUSTOMER_NAME) as CUSTOMER_NAME,
     upper(trim(CITY)) as CITY
from {{source('raw', 'CUSTOMERS') }}
