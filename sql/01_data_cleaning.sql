-- Remove invalid data (negative quantity, null customers)
-- Convert text to numeric types
-- Create revenue column

DROP TABLE IF EXISTS clean_orders;

create table clean_orders as
select 
    invoice_no,
    stock_code,
    description,
    cast(quantity as int) as quantity,
    cast(unit_price as numeric) as unit_price,
    TO_TIMESTAMP(invoice_date, 'MM/DD/YYYY HH24:MI') as invoice_date,
    customer_id,
    country,

    -- Revenue calculation
    cast(quantity AS INTEGER) * CAST(unit_price AS NUMERIC) AS revenue

from orders_p2
where 
    customer_id is not null
    and customer_id <> ''

    AND quantity ~ '^[0-9]+$'      -- valid numeric
    AND unit_price ~ '^[0-9]+(\.[0-9]+)?$'   -- valid price
        
    AND CAST(quantity AS INTEGER) > 0
    AND CAST(unit_price AS NUMERIC) > 0;

--verify cleaned data
SELECT COUNT(*) FROM clean_orders;
