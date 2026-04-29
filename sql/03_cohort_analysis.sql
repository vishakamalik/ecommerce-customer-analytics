--STEP 1: Find First Purchase (Cohort Creation)

DROP TABLE IF EXISTS cohort_base;

create table cohort_base as
select 
    customer_id,
    TO_CHAR(min(DATE_TRUNC('month', invoice_date)), 'YYYY-MM') AS cohort_month
from clean_orders
group by customer_id


--STEP 2: Attach Cohort to Every Order 

DROP TABLE IF EXISTS cohort_orders;

create table cohort_orders as
Select
	O.customer_id,
	to_char(date_trunc('month', o.invoice_date), 'YYYY-MM') as order_month,
	C.cohort_month
from clean_orders o
Join cohort_base c
on o.customer_id = c.customer_id
limit 10;

--STEP 3: Calculate Month Difference 

DROP TABLE IF EXISTS cohort_index;

CREATE TABLE cohort_index AS
SELECT *,
(DATE_PART('year', (order_month || '-01')::date) -
DATE_PART('year', (cohort_month || '-01')::date)) * 12 +
(DATE_PART('month', (order_month || '-01')::date) -
DATE_PART('month', (cohort_month || '-01')::date))
AS month_number
FROM cohort_orders; 

-STEP 4: Count Customers per Month 

SELECT 
    cohort_month,          -- the month the customer first purchased
    month_number,          -- how many months since that first purchase
    COUNT(DISTINCT customer_id)  -- no. of unique customers active in that month
FROM cohort_index
GROUP BY cohort_month, month_number;

--STEP 5: Convert to Retention Rate

DROP TABLE IF EXISTS retention_rate;

create table retention_rate as
select 
Cohort_month,
Month_number,
COUNT(DISTINCT customer_id) * 100.0 /
FIRST_VALUE(COUNT(DISTINCT customer_id)) 
OVER (PARTITION BY cohort_month ORDER BY month_number)
AS retention_rate
FROM cohort_index
GROUP BY cohort_month, month_number;

select * from retention_rate limit 10;
