
SELECT 
	cohort_year,
	COUNT(DISTINCT customerkey) AS total_customers,
	SUM(total_net_revenue) AS total_revenue,
	SUM(total_net_revenue) / COUNT(DISTINCT customerkey) AS revenue_per_customer
	
FROM cohort_analysis 

WHERE
	orderdate = minimum_order 
/*
 We added this condition to factor in the contribution of each cohort
 to the proceeding cohort. Since most of the purchase is in the first purchase,
 we can assume that we can order date is equal to the minimum order date which is
 the cohort year.
 */

GROUP BY 
	cohort_year