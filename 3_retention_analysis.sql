WITH last_purchase AS (
	SELECT
		cohort_year,
		customerkey,
		cleaned_name,
		minimum_order,
		MAX(orderdate)OVER(PARTITION BY customerkey) AS last_purchase_date
		
	FROM cohort_analysis 
), customer_statuses AS (

		SELECT
			customerkey,
			cleaned_name,
			last_purchase_date,
			CASE
				WHEN last_purchase_date >= (SELECT MAX(orderdate) FROM sales)  - INTERVAL '6 MONTH' THEN 'ACTIVE'
				ELSE 'CHURNED'
			END AS customer_status,
			cohort_year
			
		FROM last_purchase
		
		WHERE 
			minimum_order <= (SELECT MAX(orderdate) FROM sales)  - INTERVAL '6 MONTH'
				
		
		GROUP BY
			cohort_year,
			customerkey,
			cleaned_name,
			last_purchase_date
			
		ORDER BY
			customerkey
)

SELECT
	cohort_year,
	customer_status,
	COUNT(customerkey) AS status_totals,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS customer_total,
	ROUND(100* (COUNT(customerkey)/SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year)), 2) AS percentage_total_rate_of_change

FROM customer_statuses

GROUP BY 
	cohort_year,
	customer_status
	
