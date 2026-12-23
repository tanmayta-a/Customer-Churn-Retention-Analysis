# Customer Churn & Retention Analysis

**An End-to-End Data Analytics Project | Excel • PostgreSQL • Power BI**

Analyzing customer behavior, identifying high-risk segments, and evaluating churn-related monthly revenue exposure to uncover actionable customer retention opportunities.

---

## 1. Project Overview

Customer churn is a critical business challenge for subscription-based companies. Customer attrition directly affects recurring revenue, customer lifetime value, and long-term business growth.

This project explores customer churn patterns in a telecommunications dataset to identify the factors and customer segments associated with higher churn. It combines data preparation, exploratory analysis, PostgreSQL-based business analysis, and interactive Power BI visualizations to translate raw customer data into actionable business insights.

**Primary Objective:** Identify high-risk customer segments, quantify their associated monthly revenue exposure, and highlight opportunities for targeted retention strategies.

## 2. Business Objectives

- Measure overall customer churn and retention performance.
- Analyze churn patterns across contract types, tenure, and service categories.
- Identify customer segments with elevated churn rates.
- Quantify monthly revenue exposure associated with churned customers.
- Investigate the relationship between Tech Support availability and churn.
- Prioritize customer segments for further retention investigation.
- Present findings through an interactive business intelligence dashboard.

## 3. Technology Stack

| Technology | Application |
|---|---|
| Microsoft Excel | Data cleaning, preparation, categorization, and exploratory analysis |
| PostgreSQL | Business analysis, aggregations, segmentation, and SQL-based insights |
| Power BI | Interactive dashboard development and data visualization |

## 4. Dataset Overview

The project uses a telecommunications customer churn dataset containing **7,043 customer records**.

The dataset includes information related to:

- Customer demographics
- Customer tenure
- Contract type
- Internet and additional services
- Payment methods
- Monthly and total charges
- Customer churn status

### Data Preparation

The data preparation process included:

- Reviewing data quality and identifying missing values.
- Preparing the dataset for analytical use.
- Creating a numerical churn indicator (`Churn_Flag`).
- Categorizing customer tenure (`Tenure_Category`).
- Categorizing monthly charges (`MonthlyCharges_Category`).
- Checking important fields before performing business analysis.

The customer identifier was excluded from aggregate analysis to avoid treating an identification field as an analytical measure.

## 5. Analytical Approach

The project followed a structured analytics workflow:

**Data Preparation → Exploratory Analysis → SQL Business Analysis → Power BI Dashboard → Business Recommendations**

### Excel – Data Preparation & Exploration

- Examined customer attributes and churn distribution.
- Prepared analytical categories.
- Reviewed customer and service-level patterns.
- Organized the data for further analysis.

### PostgreSQL – Business Analysis

PostgreSQL was used to investigate business questions through structured queries and analytical techniques.

#### Key Business Questions

1. What is the overall churn rate and how many customers have left the service?
2. How much monthly revenue exposure is associated with churned customers?
3. Which contract type contributes the highest churn-related revenue exposure?
4. Which customer segments demonstrate elevated churn rates?
5. Which new customers are associated with higher churn?
6. Which churned customers have relatively high monthly charges?
7. How does churn vary across monthly charge levels?
8. Which segments meet the defined retention opportunity screening criteria?
9. How can customer segments be ranked based on churn rate?
10. How can the findings be consolidated into a reusable business summary view?

#### SQL Concepts Applied

- Aggregate functions: `COUNT()`, `SUM()`, `AVG()`
- Filtering and grouping: `WHERE`, `GROUP BY`, `HAVING`
- Conditional logic: `CASE WHEN`
- Common Table Expressions (CTEs)
- Subqueries
- Percentile analysis: `PERCENTILE_CONT()`
- Window functions: `DENSE_RANK()`
- Null handling: `NULLIF()`
- Views: `CREATE OR REPLACE VIEW`

### Power BI – Dashboard Development

Developed a two-page interactive dashboard to communicate the analysis and support business-oriented exploration.

## 6. Key Business Findings

### Overall Customer Performance

| KPI | Result |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Retained Customers | 5,174 |
| Overall Churn Rate | 26.54% |
| Churned Monthly Revenue Exposure | ~139.13K |

### Finding 1: Contract Type Is Associated with Different Churn Levels

| Contract Type | Customers | Churned Customers | Churn Rate |
|---|---:|---:|---:|
| Month-to-month | 3,875 | 1,655 | 42.7% |
| One year | 1,473 | 166 | 11.3% |
| Two year | 1,695 | 48 | 2.8% |

**Business Insight:** Month-to-month customers demonstrate substantially higher observed churn than customers on longer-term contracts. This group also represents an important retention opportunity.

### Finding 2: Monthly Revenue Exposure Is Concentrated in Month-to-Month Customers

Month-to-month customers account for approximately **120.85K** in monthly revenue exposure associated with churned customers, representing approximately **86.9%** of the total churned monthly revenue exposure.

**Business Insight:** Retention initiatives focused on month-to-month customers may deserve priority because of their contribution to churn-related revenue exposure.

### Finding 3: Tech Support and Customer Churn

Among month-to-month Fiber Optic customers:

| Tech Support | Observed Churn Rate |
|---|---:|
| Without Tech Support | 57.52% |
| With Tech Support | 38.86% |

**Difference: 18.66 percentage points**

**Business Insight:** Customers with Tech Support show a lower observed churn rate in this segment. This relationship is associative and does not establish causation.

### Finding 4: Highest-Risk Customer Segment

The combination of:

- Month-to-month contract
- Fiber Optic internet service
- New customer tenure

shows an observed churn rate of approximately **70.55%**.

**Business Insight:** This segment is a strong candidate for further investigation and targeted early-stage retention efforts.

### Finding 5: Retention Opportunity Screening

A project-defined screening framework was applied to identify segments meeting all three conditions:

- At least 50 customers.
- Observed churn rate of at least 30%.
- At least 1,000 in monthly charges associated with churned customers.

**Screening Results:**

| Metric | Result |
|---|---:|
| Priority Segments Identified | 4 |
| Customers in Priority Segments | 2,788 |
| Combined Observed Churn Rate | 51.9% |
| Monthly Revenue Exposure | ~113.5K |

*Note: These thresholds are project-specific analytical screening criteria, not universal business benchmarks. Revenue exposure represents monthly charges associated with churned customers, not confirmed realized revenue loss.*

## 7. Power BI Dashboard

The dashboard is organized into two analytical pages.

### Page 1 – Executive Overview

Provides a consolidated view of customer churn performance and key business metrics.

**Dashboard Components:**
- Total customer, churned customer, and retention KPIs.
- Overall churn rate.
- Churn distribution by contract type.
- Churn analysis by internet service.
- Churn patterns by tenure category.
- Interactive slicers for business exploration.
- Key business insights.
- Reset filters and page navigation.

### Page 2 – Retention Opportunity Analysis

Focuses on identifying high-risk customer segments and evaluating retention opportunities.

**Dashboard Components:**
- Priority segment KPIs.
- Risk versus monthly revenue exposure scatter plot.
- Highest-risk customer segment.
- Tech Support and churn comparison.
- Retention-focused business insights.

## 8. Dashboard Preview

### Executive Overview

![Executive Overview](Dashboard_Screenshots/Executive_Overview.png)

### Retention Opportunity Analysis

![Retention Opportunity Analysis](Dashboard_Screenshots/Retention_Analysis.png)

## 9. Dashboard Demo

Watch the interactive Power BI dashboard walkthrough:

[▶ View Customer Churn & Retention Analysis – Dashboard Demo](https://youtu.be/kiIondaqM3w)

## 10. Business Recommendations

Based on the observed analytical patterns, the following business actions could be explored:

1. **Prioritize Month-to-Month Customers:** Investigate targeted retention offers and contract renewal strategies.
2. **Focus on Early-Tenure Customers:** Explore onboarding improvements and early engagement initiatives.
3. **Investigate High-Risk Fiber Optic Segments:** Evaluate service experience and customer support opportunities.
4. **Review Tech Support Availability:** Investigate whether improved support accessibility could contribute to better retention.
5. **Monitor Revenue Exposure:** Consider both churn rate and associated monthly charges when prioritizing retention initiatives.

These recommendations are based on observed patterns and should be validated through further business investigation.

## 11. Key Skills Demonstrated

- Data Cleaning & Preparation
- Exploratory Data Analysis
- PostgreSQL & Advanced SQL
- Customer Segmentation
- Churn and Retention Analysis
- Revenue Exposure Analysis
- Business Intelligence
- Power BI Dashboard Development
- Data Storytelling
- Business Insight Generation

## 12. Author

**Tanmayta Agrawal**

Aspiring Data Analyst

**Technical Skills:** Excel | PostgreSQL | Power BI

[GitHub Profile](https://github.com/tanmayta-a)

---

*This project was developed to apply data analytics techniques to a real-world business-oriented customer retention problem.*
