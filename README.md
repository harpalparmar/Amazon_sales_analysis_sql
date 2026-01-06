Amazon Sales & Analysis (SQL Project)
📌 Project Overview

This project focuses on analyzing Amazon retail sales performance and customer behavior using a structured star schema–based dataset.
The entire analysis is performed using MySQL, covering data cleaning, sales metrics, customer segmentation, product performance, order trends, and time-based insights.

The primary objective of this project is to extract business-ready insights that help understand revenue drivers, customer purchasing patterns, and overall operational performance in an e-commerce environment.

📂 Dataset Information

Source: GitHub

Dataset Name: Amazon Sales Dataset (Star Schema)

Dataset Link:
https://github.com/AshaoluV/Amazon-Sales-Project

Structure: Fact & Dimension tables (Data Warehouse–style modeling)

🔹 Database Schema
📌 Fact Table

fact_sales

Transaction-level sales data

Revenue, quantity, and order details

References to customer, product, seller/store, and date dimensions

📌 Dimension Tables

dim_customers – customer demographics & segments

dim_products – product categories & attributes

dim_orders – order-level information

dim_dates – date, month, year, quarter

dim_sellers / stores – seller or fulfillment details

👉 This star schema enables fast analytical querying and closely mirrors real-world BI and data warehouse systems used in the industry.

📊 Key Business Insights
💰 Overall Sales Performance

Total Revenue: ₹138+ Million

Average Order Value (AOV): ₹2,700+

➡️ Indicates strong overall sales performance with consistent order sizes.

👥 Customer Behavior Insights

High-value customers contribute a major share of total revenue

Repeat customers dominate overall transactions

Customer segmentation highlights loyal vs price-sensitive buyers

🧩 Top Customer Segments by Revenue

Loyal Customers: ₹14.16M

Budget Shoppers: ₹14.06M

Regular Customers: ₹13.85M

➡️ Loyal and value-focused customers are the key revenue drivers and ideal targets for loyalty programs.

📦 Product & Category Insights

Certain product categories consistently outperform others

A small percentage of products generate a large portion of total revenue

Identification of top-selling SKUs and high-margin products

➡️ Helps optimize inventory planning and pricing strategies.

🏬 Seller / Store Performance Insights

Revenue distribution varies significantly across sellers/stores

Some sellers consistently outperform others

Performance comparison enables benchmarking and seller optimization

📅 Time-Based Sales Trends

Clear month-wise and year-wise revenue patterns

Seasonal spikes observed during specific periods

Useful for:

Demand forecasting

Campaign planning

Promotional timing

🛠️ Tools & Technologies Used
🔹 Database

MySQL

🔹 SQL Techniques Applied

JOINs

GROUP BY & HAVING

Subqueries

Common Table Expressions (CTEs)

Window Functions (RANK, DENSE_RANK, ROW_NUMBER)

Conditional logic using CASE

🔹 Visualization

Microsoft Excel

Pivot Tables

Charts

Slicers

🔹 Presentation

Insight-driven single-slide dashboard

Business-focused storytelling

📌 Key Learnings

Practical experience with data warehouse and star schema modeling

Strong hands-on exposure to SQL analytical querying

Ability to transform raw data into actionable business insights

Better understanding of real-world retail and e-commerce metrics

🚀 Conclusion

This project demonstrates how SQL can be effectively used for end-to-end retail data analysis, from raw transactional data to meaningful business insights.
It closely aligns with real-world tasks performed in Data Analyst and Business Intelligence roles.
