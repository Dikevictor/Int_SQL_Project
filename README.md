# Intermediate SQL  -- Sales Analysis

## Overview 
Analysis of customer behavior, retention, and lifetime value for an e-commerce company to improve customer retention and maximize revenue. 

## Business Questions 
1. **Customer Segmentation:** Who are our most valuable customers?
2. **Cohort Analysis:** How do different customer groups generate revenue?
3. **Retention Analysis:** Who has not purchased recently? 

## Analysis Approach

### 1. Customer Segmentation Analysis
- Categorized customers based on total lifetime value (LTV)
- Assigned customers to High, Mid and Low values segments
-Calculated key metrics: total revenue

**Query:** [1_customer_segmentation.sql](1_customer_segmentation.sql)

**Visualization:**

<img src="Images/1_ltv-segmentation_with_revenue.png" alt="customer_segmentation" style="width:50%; height: auto;">

**Key Findings:**
- High-value segment (25% of customers) drives 66% of revenue ($135.4M)
- Mid-value segment (50% of customers) generate 32% of revenue ($66.6M)
- Low-value segment (25% of revenue ($4.3M))

**Business Insight**

 - Extreme Revenue Concentration ("The Whale Effect"): Your business is highly dependent on a small percentage of users. The top $25\%$ of customers (3-HIGHER) generate a massive $65.6\%$ of all business value ($135.4\text{M}$ out of $\$206.4\text{M}$ total). Every $1\%$ of churn in this group is disproportionately devastating to the bottom line.

 - Significant, High-Potential Middle Class: The 2-MEDIUM tier is your largest population (comprising $50\%$ of all customers, based on prior analysis) and generates nearly a third ($32.3\%$) of total revenue. It holds the largest volume of accounts with unfulfilled upselling potential.

 - High-Volume, Low-Value Long Tail: The 1-LOWER group represents $25\%$ of your customer base but contributes only $2.1\%$ of revenue. Their primary value may be brand footprint or user volume, rather than financial contribution, suggesting potentially high marginal servicing costs relative to their output.


### 2. Cohort Analysis
- Tacked revenue and customer count per cohorts
- Cohort were grouped by year of first purchase
- Analyzed customer retention at a cohort level

**Query:** [2_cohort_analysis.sql](/2_cohort_analysis.sql)


**Visualization:**

<img src="Images/2_cohort_analysis.png" alt="cohort_analysis" style="width:50%; height: auto;">

.. **Key Findings:**
- Revenue per customer show an alarming decreasing trend over time
     - 2022-2024 cohorts are consistently performing worse than earlier cohorts
     - NOTE: Although not revenue is increasing, this is likely due to a larger customer base, which is not reflective of customer value.


**Business Insights**
- There is a general decline in the value of each customer (i.e the average amount a customer spends). This needs further investigation. 
- In 2022, customer acquisition peaked, but the value of the customer still went down. This means that we still need to look into the quality of the customer acquired. 
- In 2023 and 2024, both the customer acquired and the revenue generated dropped sharply indicating a looming revenue decline crisis. This may require drastic intervention. 


### 3. Customer Retention 
**Query:** [3_retention_analysis.sql](/3_retention_analysis.sql)

- Identified customers at risk of churning 
- Analyzed last purchase patterns
- Calculated customer-specific metrics


**Visualization:**

<img src="Images/active_churn_rate_by_cohort.png" alt="retention_analysis" style="width:50%; height: auto;">


**📊 Key Findings:** 

- Consistent Churn Baseline of around ~90% to 91% is seen for every single cohort, with a small remaining segment staying active.This uniformity in churn rate from 2015 to 2018 of about 90% shows that increase sales does not increase retention. The problem lies with engaging already acquired customers. 

- Despite the massive growth in 2018 and 2022, the retention rate is still around ~10% show that customer acquisition does to does not fix the retention problem. This indicates that the retention problem is established and intervention is required to break the pattern. 


 
 **Business Insights**
- The "Leaky Bucket" Performance Floor: Regardless of whether a customer was acquired in 2015 or 2023, long-term retention stubbornly flatlines between 8.4% and 10.4% active. This indicates a structural retention issue rather than an acquisition problem—bringing in more users is simply pouring more water into a highly predictable leaky bucket.

- Scale-Efficient Marketing vs. Scale-Agnostic Product: Your acquisition team is highly effective, successfully engineering massive customer growth spikes in 2018 (7,446 customers) and 2022 (9,010 customers). However, your product's retention loops fail to capitalize on this scale, as the active user proportion remains completely unchanged during peak volume years.

- The 2022 Cohort is Your Highest-Leverage Asset: Holding your largest single pool of active users (937 customers) and the highest baseline retention rate (10.4%), the 2022 cohort represents an immediate, high-value priority for targeted loyalty and win-back campaigns before they decay down to historical baselines.

## Strategic Recommendations

**1. Customer Segmentation**


* **3-HIGHER ($65.6\%$ of revenue):** Keep these big spenders happy and loyal by giving them VIP perks, and use automatic alerts to check in on them immediately if they stop buying.
* **2-MEDIUM ($32.3\%$ of revenue):** Convince this middle group to spend more by offering them special bundles and rewards when they hit specific spending goals.
* **1-LOWER ($2.1\%$ of revenue):** Grow their spending by creating low-cost, starter product bundles and offering small discounts on their next purchase if they invite a friend and also ensure this segment is profitable by shifting their entire cost-to-serve to automated channels ($e.g.$, AI chatbots) and introducing Minimum Order Value (MOV) thresholds to ensure every transaction covers its operational cost.


**2. Cohort Analysis**

- Shift Focus from Volume to Quality in Customer Acquisition: While customer acquisition hit record numbers in 2022 (9,010 customers), the average revenue per customer has steadily dropped by nearly 32% since its 2016 peak. Massive customer numbers are hiding the fact that individual cohort values are diluting, meaning marketing should pivot toward targeting high-value, high-intent buyer personas.

- Revamp Pricing, Tiering, or Upsell Strategies: The downward exponential trend in revenue per customer indicates that newer cohorts are either buying lower-tier products, utilizing heavy discounts, or failing to purchase repeatedly after their initial conversion. To reverse this, introduce premium or bundled offerings, implement structured post-purchase email sequences to drive immediate second purchases, and limit deep acquisition discounts.

- Launch a "Cohort Recovery" Loyalty Campaign for the 2020–2024 Base: The sheer volume of customers acquired between 2022 and 2023 (14,900 customers combined) represents a massive audience base that came in at a lower spend efficiency. Launching a targeted retention or loyalty program specifically geared toward these recent, lower-spending cohorts can extract massive latent value and push their lifetime value back toward historical baseline levels ($\sim \text{\$2,800}+$ per customer).

**3. Customer Retention**

- Investigate the 2022 Cohort Immediately: The 2022 cohort currently holds your highest active volume ($937$ customers). Run a targeted retention campaign right now to prevent them from dropping into the standard $90\%$ churn trap.

- Audit the 6-Month Drop-off: Since your SQL logic classifies "Active" based on a strict 6-month window, you need to figure out exactly why users stop buying between months 3 and 6. Is it a lack of product selection? Missing automated re-engagement emails? These are few of the possible.

- Re-allocate Budget: It is significantly cheaper to retain an existing customer than to acquire a new one. Temporarily re-allocate a percentage of your acquisition budget into building loyalty programs, subscription models, or personalized email workflows to move that baseline active rate from $9.5\%$ closer to $15\%-20\%$.


## Technical Details 
- **Database:** PostgreSQL
- **Dataset:** CONTOSO
- **Analysis Tools:** PostgreSQL, VS code, DBeaver, Pg Admin
- **Visualization:** Google Gemini
