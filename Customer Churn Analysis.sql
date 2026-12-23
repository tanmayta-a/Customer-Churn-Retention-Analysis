--Creating Table

CREATE TABLE customer_churn (
    customerID VARCHAR(50),
    gender VARCHAR(20),
    SeniorCitizen INT,
    Partner VARCHAR(10),
    Dependents VARCHAR(10),
    tenure INT,
    PhoneService VARCHAR(10),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(30),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(10),
    PaymentMethod VARCHAR(50),
    MonthlyCharges NUMERIC(10,2),
    TotalCharges NUMERIC(10,2),
    Churn VARCHAR(10),
	Tenure_Catego
);

--SOLVING REAL BUSINESS PROBLEM

-- 1:- How much Monthly Revenue is associated with customers who have churned?
   SELECT COUNT(*)AS churned_customers,
	   ROUND(SUM(Monthlycharges),2) as churned_monthly_revenue,
	   ROUND(AVG(Monthlycharges),2) as average_charge_churned_customers
	   from customer_churn 
	   where churn_flag=1;

--Customer count alone does not show financial impact. 
--This query connects churn with monthly revenue exposure.	

-- 2:-Which contract type contributes the greatest monthly revenue exposure from churned customers?

	  select contract,
	  count(*) AS churned_customers,
	  ROUND(SUM(Monthlycharges),2) as churned_monthly_revenue,
	  ROUND(AVG(Monthlycharges),2) as average_monthly_charge
	  from customer_churn 
	  where churn_flag=1
	  group by contract
	  order by churned_monthly_revenue desc;
	  
--This helps the business understand where the financial impact of churn is concentrated.

-- 3:-Which customer segment have both a high churn rate and meaningful monthly revenue exposure?

	  select contract,
	         internetservice,
	         Tenure_Category,
	         MonthlyCharges_Category,
	         count(*) as total_customers,
	         sum(churn_flag)as churned_customers,
	         round(100.0* sum(churn_flag)/ count(*),2) as churn_rate,
	         round(sum(monthlycharges),2) as total_monthly_revenue,
	         round(sum (
			 case when churn_flag=1 then monthlycharges
			 ELSE 0
	         end),2) as churned_monthly_revenue
	  from customer_churn
	  group by 1,2,3,4
	  having count(*)>=50
	  order by churned_monthly_revenue desc;

--	High Churn+High Revenue Loss=Retention Opportunity

-- 4:-Which new customers are most associated with churn,and what characteristics do they share?

	   select contract,
	         internetservice,
	         Techsupport,
	         MonthlyCharges_Category,
	         count(*) as total_customers,
	         sum(churn_flag)as churned_customers,
	         round(100.0* sum(churn_flag)/ count(*),2) as churn_rate,
	         round(sum(monthlycharges),2) as total_monthly_revenue
	  from customer_churn
	  where tenure_category='New'
	  group by 1,2,3,4
	  having count(*)>=30
	  order by churn_rate desc;

--This can help investigate whether the company is losing customers during the early customer lifecycle.  
    
-- 5:-Which indiviual customers have high monthly charges and have already churned?

	  select customerid,
	         contract,
             internetservice,
			 tenure,
			 monthlycharges,
			 totalcharges,
			 techsupport,
			 churn
	from customer_churn where churn_flag=1 
	order by monthlycharges desc limit 20;

--This creates a customer-level investigation list for the business team.	

-- 6:-Is churn concentrated among customers with relatively high monthly charges?

	  with charge_threshold as (
         select 
		      percentile_cont(0.75)
			  within group(order by monthlycharges)as high_charge_threshold
			  from customer_churn
	  )
     select 
	 case 
	 when monthlycharges>=high_charge_threshold
	 then 'High-value charge group'
	 else 'Other customers' end as customer_group,

	count(*) as total_customers,
	sum(churn_flag)as churned_customers,
	round(100.0* sum(churn_flag)/ count(*),2) as churn_rate,
	round(sum(monthlycharges),2) as total_monthly_revenue

	from customer_churn 
	cross join charge_threshold

	group by 
	 case 
	 when monthlycharges>=high_charge_threshold
	 then 'High-value charge group'
	 else 'Other customers'
	 end;

--The analysis identifies whether customers with relatively high monthly charges are more exposed to churn, helping the business understand potential revenue risk among higher-value customers.”	 


-- 7:-Does a segment with a high churn rate also represent a large share of the company's monthly revenue?

	  with segment_summary as (
      select
	  contract,
      internetservice,
      count(*) as total_customers,
      sum(churn_flag) as churned_customers,
      sum(monthlycharges) as monthly_revenue,
      sum(case when churn_flag=1 then monthlycharges 
	  else 0 
	  end) as churned_monthly_revenue
      from customer_churn
      group by 1,2
	  )

select contract,
       internetservice,
	   total_customers,
	   churned_customers,
       round(100.0* churned_customers/total_customers,2)as churn_rate,
       round(monthly_revenue,2) as monthly_revenue,
       round(churned_monthly_revenue,2) as churned_monthly_revenue,
       round(100.0*churned_monthly_revenue/nullif(monthly_revenue,0),2) as percentage_of_revenue_Exposed
from segment_summary
order by percentage_of_revenue_exposed desc;

--A segment may have a high churn rate but contain very few customers. 
--Another segment may have a lower churn rate but much greater revenue exposure.
--This query helps distinguish those situations.
	
-- 8:- Which segments meet clearly defined conditions for further retention investigation?
--Here, we use an illustrative screening rule:
     --At least 50 customers
     --Churn rate at least 30%
     --At least ₹/currency 1,000 in monthly charges associated with churned customers
	 --The monetary threshold is only a project screening parameter, not a universal business rule.

with segment_analysis as (
select 
contract,internetservice,tenure_category,techsupport,
count(*) as total_customers,
sum(churn_flag) as churned_customers,
round(100.0*sum(churn_flag)/count(*),2) as churn_rate,
round(sum(Case when churn_flag=1 then monthlycharges else 0 end ),2) as churned_monthly_revenue
from customer_churn
group by 1,2,3,4
)
select * from segment_analysis where total_customers>=50 an

            --Window function segment ranking
 -- (9):-Rank Segments by Churn Rate Using a Window Function
with segment_Summary as (
select contract,
internetservice,
techsupport,
count(*)as total_Customers,
sum(churn_flag) as churned_customers,
round(100.0*sum(churn_flag)/count(*),2)as churn_rate
from customer_churn
group by 1,2,3
having count(*)>=50
)
select *,
       dense_rank()over(order by churn_rate desc)
as churn_rate_rank
from segment_Summary
order by churn_rate_rank;
        ***

-- (10):-Creating a Final Business Summary Table

create or replace view churn_business_summary as 
select contract,internetservice,techsupport,tenure_category,monthlycharges_category,
count(*) as total_customers,
sum(churn_flag)as churned_customers,
count(*)-sum(churn_flag)as retained_customers,
round(100.0*sum(churn_flag)/count(*),2)as churn_rate,
round(sum(monthlycharges),2) as total_monthly_revenue,
round(sum(case when churn_flag=1 then monthlycharges else 0 end),2)as churned_monthly_revenue
from customer_churn
group by 1,2,3,4,5;

select * from churn_business_summary order by churned_monthly_revenue desc;




