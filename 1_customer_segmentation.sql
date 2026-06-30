
WITH customer_ltv AS (
	SELECT
		customerkey,
		cleaned_name,
		SUM(total_net_revenue) AS total_ltv
	
	FROM cohort_analysis ca
	
	GROUP BY 
		customerkey,
		cleaned_name
), percentile AS (

		SELECT 
			PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_ltv) AS the_25th_Percentile,
			PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_ltv) AS the_75th_Percentile
		FROM customer_ltv
), segment AS (

		SELECT 
			cl.*,
			CASE 
				WHEN cl.total_ltv < ptl.the_25th_percentile THEN '1-LOWER'
				WHEN cl.total_ltv >= ptl.the_75th_percentile THEN '3-HIGHER'
				ELSE '2-MEDIUM' 
			END AS customer_segment
			
		
		FROM 
			customer_ltv cl,
			percentile ptl
)

SELECT 
	customer_segment,
	SUM(total_ltv) AS segment_ltv,
	COUNT(customerkey) AS Segment_customer_count,
	SUM(total_ltv) / COUNT(customerkey) AS average_customer_ltv
	

FROM segment

GROUP BY 
	customer_segment 
