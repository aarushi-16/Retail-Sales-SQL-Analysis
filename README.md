# 🛍️ Retail Sales SQL Analysis

## 📌 Project Overview

This project analyzes retail sales transaction data using SQL to uncover
sales trends, customer purchasing behavior, product category performance,
and revenue patterns.

The goal is to transform raw retail transaction data into meaningful
business insights using SQL.

---

## 🎯 Business Objectives

The analysis focuses on answering questions such as:

- What is the total revenue generated?
- How many units were sold?
- Which product categories perform best?
- How does sales performance differ by gender?
- Which customer age groups contribute the most revenue?
- What are the monthly sales trends?
- Who are the highest-value customers?
- How many customers are repeat buyers?
- How can customers be segmented based on spending?

---

## 🗂️ Dataset

The dataset contains retail transaction information including:

- Transaction ID
- Sale Date
- Customer ID
- Gender
- Age
- Product Category
- Quantity
- Price per Unit
- Total Amount

The dataset contains **1,000 transactions**.

---

## 🛠️ Tools & Technologies

- MySQL
- SQL
- MySQL Workbench
- VS Code
- Git & GitHub

---

## 📊 Key KPIs

| KPI | Value |
|---|---:|
| Total Transactions | 1,000 |
| Total Units Sold | 2,514 |
| Total Revenue | ₹456,000 |
| Average Transaction Value | ₹456 |

---

## 🔍 Analysis Performed

### Data Quality Analysis
- Missing value checks
- Duplicate transaction checks
- Numeric value validation
- Total amount validation

### Sales Analysis
- Overall sales performance
- Product category performance
- Gender-based sales analysis
- Age-group analysis
- Monthly sales trends

### Customer Analysis
- Top 10 customers by spending
- Repeat vs one-time customers
- Customer value segmentation
- Average customer spending

---

## 💡 Business Insights

Detailed findings from the analysis are documented in:

[`insights.md`](insights.md)

---

## 📁 Project Structure

```text
Retail-Sales-SQL-Analysis
│
├── data
│   └── retail_sales.csv
│
├── screenshots
│
├── sql
│   └── analysis.sql
│
├── insights.md
└── README.md