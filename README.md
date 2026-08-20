# 🛍️ Retail Sales SQL Analysis

## 📌 Project Overview

This project analyzes retail sales transaction data using SQL to uncover sales trends, customer purchasing behavior, product category performance, and revenue patterns.

The goal is to transform raw retail transaction data into meaningful business insights using SQL.

---

## 🎯 Business Objectives

The analysis focuses on answering questions such as:

* What is the total revenue generated?
* How many units were sold?
* Which product categories perform best?
* How does sales performance differ by gender?
* Which customer age groups contribute the most revenue?
* What are the monthly sales trends?
* Who are the highest-value customers?
* How many customers are repeat buyers?
* How can customers be segmented based on spending?

---

## 🗂️ Dataset

The dataset contains retail transaction information including:

* Transaction ID
* Sale Date
* Customer ID
* Gender
* Age
* Product Category
* Quantity
* Price per Unit
* Total Amount

The dataset contains **1,000 transactions**.

---

## 🛠️ Tools & Technologies

* MySQL
* SQL
* MySQL Workbench
* VS Code
* Git & GitHub

---

## 📊 Key KPIs

| KPI                       |    Value |
| ------------------------- | -------: |
| Total Transactions        |    1,000 |
| Total Units Sold          |    2,514 |
| Total Revenue             | ₹456,000 |
| Average Transaction Value |     ₹456 |

---

## 🔍 Analysis Performed

### Data Quality Analysis

* Missing value checks
* Duplicate transaction checks
* Numeric value validation
* Total amount validation

### Sales Analysis

* Overall sales performance
* Product category performance
* Gender-based sales analysis
* Age-group analysis
* Monthly sales trends

### Customer Analysis

* Top 10 customers by spending
* Repeat vs one-time customers
* Customer value segmentation
* Average customer spending

---

## 📸 Analysis Results

### Overall Sales Performance

![Overall Sales Performance](screenshots/overall_sales_performance.png)

### Category Performance

![Category Performance](screenshots/category_performance.png)

### Monthly Sales Trend

![Monthly Sales Trend](screenshots/monthly_sales_trend.png)

### Customer Value Segments

![Customer Value Segments](screenshots/customer_segments.png)

---

## 💡 Key Business Insights

### 1. Product Category Performance

Electronics generated the highest revenue at **₹156,905**, slightly ahead of Clothing at **₹155,580**.

Clothing recorded the highest number of transactions (**351**) and units sold (**894**), while Electronics generated more revenue despite having fewer transactions and units sold.

### 2. Gender-Based Performance

Female customers generated **₹232,840** in revenue compared with **₹223,160** from male customers.

Female customers also recorded more transactions (**510 vs. 490**) and units sold (**1,298 vs. 1,216**), indicating slightly higher overall purchasing activity.

### 3. Monthly Sales Trends

**May 2023** was the highest-revenue month, generating **₹53,150**.

The lowest recorded month was **January 2024**, with **₹1,530** in revenue. Since January 2024 appears to contain only a small portion of the dataset, this low value should not automatically be interpreted as a major business decline.

### 4. Customer Segmentation

High-value customers accounted for **202 customers** and generated **₹286,800** in revenue.

Medium-value customers accounted for **148 customers** and generated **₹102,300**.

Low-value customers represented the largest customer group with **650 customers**, but generated only **₹66,900**.

This shows that a relatively small high-value customer segment contributes a substantial share of total revenue.

### 5. Customer Value Concentration

The analysis indicates a strong concentration of revenue among high-value customers. Protecting and retaining these customers could therefore have a significant impact on overall revenue.

---

## 💼 Business Recommendations

Based on the analysis:

* Prioritize retention strategies for high-value customers.
* Create targeted offers to encourage low-value customers to increase purchase frequency and spending.
* Investigate why Electronics generates the highest revenue despite Clothing having more transactions and units sold.
* Use the strongest-performing sales periods to plan promotional campaigns.
* Develop gender- and customer-segment-based marketing strategies using observed purchasing behavior.
* Monitor future monthly sales data to determine whether the January 2024 decline represents a genuine trend or simply incomplete data coverage.

---

## 📁 Project Structure

```text
Retail-Sales-SQL-Analysis
│
├── data
│   └── retail_sales.csv
│
├── screenshots
│   ├── overall_sales_performance.png
│   ├── category_performance.png
│   ├── monthly_sales_trend.png
│   └── customer_segments.png
│
├── sql
│   └── analysis.sql
│
├── insights.md
└── README.md
```

---

## 🚀 How to Run the Project

### 1. Create the database

```sql
CREATE DATABASE retail_sales_analysis;
```

### 2. Select the database

```sql
USE retail_sales_analysis;
```

### 3. Import the dataset

Import `data/retail_sales.csv` into the `retail_sales` table using MySQL Workbench.

### 4. Run the analysis

Open:

```text
sql/analysis.sql
```

Run the SQL queries in MySQL Workbench to reproduce the analysis.

---

## 📌 Future Improvements

Possible future improvements include:

* Creating an interactive Power BI dashboard
* Adding Python-based exploratory data analysis
* Building automated data cleaning pipelines
* Adding predictive sales analysis

---

## 👩‍💻 Author

**Aarushi**

Data Analytics | SQL | Python | Power BI
