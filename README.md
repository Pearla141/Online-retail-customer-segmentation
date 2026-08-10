# Online Retail Customer Segmentation & RFM Analysis

## Project Overview

This project analyzes customer purchasing behavior using the **Online Retail dataset from Kaggle**.

The goal was to move beyond basic sales reporting and understand **who the customers are, how they behave, how valuable they are, and where there are opportunities to improve customer retention and revenue**.

I used SQL to prepare the data and perform the RFM analysis, then built an interactive Power BI dashboard to visualize customer segments, product performance, revenue trends, and business opportunities.

---

## Business Objectives

The analysis focuses on answering the following questions:

- How are customers distributed across different segments?
- Which customer segments generate the most revenue?
- Which customers are most valuable to the business?
- Which customers are at risk of becoming inactive?
- Which products contribute the most revenue and sales volume?
- Which countries generate the most revenue?
- What opportunities exist to improve customer retention and revenue?

---

## Tools & Technologies

- **SQL** – Data preparation, table creation, customer-level calculations and RFM analysis
- **Power BI** – Data visualization, dashboard development and interactive analysis
- **Excel** – Initial data review
- **Kaggle** – Online Retail dataset

---

## Project Process

### 1. Data Preparation

The raw Online Retail dataset was prepared for analysis by:

- Creating structured tables using SQL
- Cleaning and transforming relevant fields
- Handling missing customer information
- Preparing transaction-level data for analysis
- Creating customer-level metrics

### 2. RFM Analysis

Customers were evaluated using three key metrics:

**Recency** – How recently a customer made a purchase.

**Frequency** – How frequently a customer made purchases.

**Monetary** – How much revenue a customer generated.

RFM scores were calculated using a **1–5 scoring system** for each metric and combined to create an overall RFM score.

Customers were then grouped into five segments:

- Champions
- Loyal Customers
- Potential Loyalists
- At Risk
- Dormant

### 3. Power BI Dashboard

The analysis was presented through four interactive dashboard pages:

#### Customer Segmentation Dashboard
Provides an overview of:

- Total customers
- Total transactions
- Total revenue
- Average order value
- Repeat customers
- Customer segment distribution
- Revenue by segment
- Monthly revenue and customer trends
- Revenue by country

#### RFM Analysis
Explores:

- Average Recency
- Average Frequency
- Average Monetary Value
- Average RFM Score
- RFM score distribution
- Average RFM score by segment
- Recency, frequency and monetary metrics by segment

#### Products Dashboard
Analyzes:

- Total products
- Total quantity sold
- Total revenue
- Average product price
- Top-performing products
- Revenue contribution by product and customer segment

#### Business Insights & Recommendations
Summarizes the major findings from the analysis and translates them into actionable business recommendations.

---

## Key Findings

### Revenue Concentration

**Champions generate approximately 69% of total revenue**, despite representing a much smaller proportion of the customer base.

This highlights the importance of retaining high-value customers and increasing their lifetime value.

### Customer Growth Opportunity

**Potential Loyalists represent approximately 30% of customers**, making them the largest customer segment.

This group represents a significant opportunity for targeted engagement and conversion into higher-value customers.

### Geographic Concentration

The **United Kingdom contributes more than 82% of total revenue**, indicating significant dependence on a single market.

### Customer Risk

Dormant customers have the highest average recency, indicating that they have been inactive for the longest period.

This creates an opportunity for targeted re-engagement and win-back campaigns.

### Product Performance

A small number of products contribute significantly to revenue and sales volume, highlighting opportunities to focus marketing and cross-selling efforts around high-performing products.

---

## Business Recommendations

### Convert Potential Loyalists

Use personalized promotions, product recommendations and loyalty incentives to encourage Potential Loyalists to increase their purchase frequency and move toward the Champions segment.

### Retain Champions

Reward high-value customers through exclusive offers, early access to products, loyalty programs and personalized experiences.

### Re-engage Dormant Customers

Implement targeted win-back campaigns using personalized emails, discounts and product recommendations.

### Reduce Market Dependence

Explore opportunities to expand sales and marketing efforts into other countries to reduce reliance on the UK market.

### Leverage High-Performing Products

Use top-performing products for cross-selling, bundles and targeted promotions to increase customer value.

---

## Dashboard Preview

### Customer Segmentation Dashboard

![Customer Segmentation Dashboard](dashboard.JPG)

### RFM Analysis

![RFM Analysis](rfm_analysis.JPG)

### Products Dashboard

![Products Dashboard](products.JPG)

### Business Insights & Recommendations

![Business Insights](insights.JPG)

---

## Repository Contents

| File | Description |
|---|---|
| `table_creation.sql` | SQL script used to create and prepare analysis tables |
| `rfm_analysis.sql` | SQL queries used for customer-level RFM analysis |
| `dashboard.JPG` | Customer Segmentation dashboard |
| `rfm_analysis.JPG` | RFM Analysis dashboard |
| `products.JPG` | Products dashboard |
| `insights.JPG` | Business Insights & Recommendations dashboard |
| `Online Retail Customer Segmentation...` | Power BI project/report file |

---

## Conclusion

This project demonstrates how SQL and Power BI can be combined to transform transactional data into **customer-level insights and actionable business recommendations**.

Rather than focusing only on overall sales performance, the analysis identifies **customer value, behavioral patterns, retention risks, product opportunities and market concentration** to support data-driven decision-making.

**Tools:** SQL | Power BI | Excel  
**Dataset:** Online Retail – Kaggle  
**Analysis:** Customer Segmentation & RFM Analysis
