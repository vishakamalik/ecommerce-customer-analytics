# 📊 E-commerce Customer Analytics Dashboard

## 🔍 Overview

This project analyzes customer behavior using **SQL (PostgreSQL)** and **Power BI**. It focuses on understanding revenue trends, customer segmentation, and retention patterns to support data-driven business decisions.

---

## 🎯 Objectives

* Analyze overall business performance
* Identify high-value and at-risk customers
* Understand customer retention over time
* Provide actionable insights for growth

---

## 🛠️ Tech Stack

* **SQL (PostgreSQL)** → Data cleaning & analysis
* **Power BI** → Data visualization & dashboard
* **Excel/CSV** → Raw dataset

---

## 📈 Key Features

### 🔹 1. Revenue Analysis

* Monthly revenue trend
* Country-wise performance
* Key business KPIs (Revenue, Customers, AOV)

---

### 🔹 2. RFM Customer Segmentation

* Recency, Frequency, Monetary analysis
* Customer segmentation:

  * High Value
  * Loyal Customers
  * At Risk
  * Lost Customers
* Identification of top revenue-generating customers

---

### 🔹 3. Cohort-Based Retention Analysis

* Customer grouping by first purchase month
* Retention tracking over time
* Cohort heatmap & retention trend

---

## 📊 Dashboard Preview

![Dashboard](images/dashboard.png)

---

## 🧠 Key Insights

* Identified high-value and at-risk customers and revenue contribution by customer segments
* Customer retention drops significantly after initial months
* High-value customers show strong repeat purchase behavior
* At-risk customers can be targeted for retention strategies

---

## 🧩 SQL Workflow

### 1. Data Cleaning

* Removed null and invalid records
* Converted data types
* Created revenue column

### 2. RFM Analysis

* Calculated recency, frequency, monetary metrics
* Applied NTILE scoring
* Created customer segments

### 3. Cohort Analysis

* Identified first purchase month
* Calculated monthly retention
* Generated retention rates

---

## 📂 Project Structure

```
ecommerce-customer-analytics/
│
├── sql/
│   ├── 01_data_cleaning.sql
│   ├── 02_rfm_analysis.sql
│   ├── 03_cohort_analysis.sql
│
├── powerbi/
│   └── dashboard.pbix
│
├── images/
│   └── dashboard.png
│
└── README.md
```

---

## 🚀 How to Run

1. Import dataset into PostgreSQL
2. Run SQL scripts in order:

   * `01_data_cleaning.sql`
   * `02_rfm_analysis.sql`
   * `03_cohort_analysis.sql`
3. Open Power BI file
4. Connect to PostgreSQL database
5. Load tables and explore dashboard

---

## 💼 Business Impact

This project helps businesses to:

* Improve customer retention strategies
* Identify high-value customers
* Optimize marketing campaigns
* Increase revenue through data insights

---

## 📌 Future Improvements

* Add predictive analytics (customer churn prediction)
* Automate data pipeline
* Deploy dashboard online

---

## 🙌 Author

**Vishaka Malik**

---
