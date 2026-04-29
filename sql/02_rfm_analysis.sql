-- RFM Scoring 
-- Recency: days since last purchase
-- Frequency: number of orders
-- Monetary: total revenue

DROP TABLE IF EXISTS rfm_scores;

create table rfm_scores as
    with rfm as (
        select 
            customer_id, 
            current_date - max(invoice_date) as recency,
            count(distinct invoice_no) as frequency,
            sum(revenue) as monetary
            from clean_orders_p2
            group by customer_id
    ),

rfm_scored AS(
    select *,
        NTILE(5) over (order by recency desc) as r_score,
        NTILE(5) over (order by frequency asc) as f_score,
        NTILE(5) over (order by monetary asc) as m_score
    from rfm;	
)

SELECT *,
    (r_score || f_score || m_score) AS rfm_score
FROM rfm_scored;

select * from rfm_scores limit 10;

--segmentation

DROP TABLE IF EXISTS rfm_segments;

create table rfm_segments as
    select *,
    case 
        when r_score >= 4 and f_score >= 4 and m_score >= 4 then 'High Value'
        when r_score >= 3 and f_score >= 3 then 'Loyal Customers'
        when r_score <= 2 and f_score >= 3 then 'At Risk'
        when r_score <= 2 then 'Lost Customers'
        else 'Regular'
    end as segment
from rfm_scores;

select * from rfm_segments where segment = 'High Value';

--Revenue from high-value customers
select sum(monetary) total_revenue
from rfm_segments 
where segment = 'High Value';

--Count high-value customers
select count(*)
from rfm_segments 
where segment = 'High Value';












