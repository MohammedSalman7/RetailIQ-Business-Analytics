# RetailIQ Business Analytics Dashboard

A complete end-to-end Business Analytics project built using SQL, Python ETL, Power BI, and DAX.

The project analyzes retail sales data to uncover revenue trends, customer behavior, regional performance, product insights, and profitability metrics through an interactive Power BI dashboard.

---

## Author

**Mohammed Salman**

GitHub: https://github.com/MohammedSalman7

---

# Data Model (Star Schema)

![Star Schema](Screenshots/star_schema_model.png)

---

# Dashboard Screenshots

## 1. Complete Dashboard Overview

![Dashboard Overview](Screenshots/dashboard-overview.png)

---

## 2. KPI Summary Cards

Key business metrics including:

- Total Sales
- Total Profit
- Profit Margin %
- Total Orders

![KPI Summary](Screenshots/kpi-summary.png)

---

## 3. Monthly Sales Trend

Displays sales performance across months and helps identify seasonal patterns and growth opportunities.

![Monthly Sales Trend](Screenshots/monthly-sales-trend.png)

---

## 4. Top Products by Sales

Highlights the highest-performing products contributing to overall revenue.

![Top Products](Screenshots/top-products.png)

---

## 5. Category & Region Analysis

Analyzes sales distribution across product categories and geographical regions.

![Category Region Analysis](Screenshots/category-region-analysis.png)

---

## 6. Regional Filter Analysis

Interactive filter allowing users to analyze performance for specific regions.

![West Region Filter](Screenshots/west-region-filter.png)

---

# Project Architecture

```text
Raw Data (CSV)
      │
      ▼
Python ETL Pipeline
      │
      ▼
Cleaned Dataset
      │
      ▼
SQL Database
      │
      ▼
Power BI Data Model
      │
      ▼
DAX Measures
      │
      ▼
Interactive Dashboard
```

---

# Tech Stack

### Data Processing

- Python
- Pandas

### Database

- SQL

### Visualization

- Power BI
- DAX

### Development Tools

- VS Code
- Git
- GitHub

---

# Dataset

Retail Superstore Sales Dataset

The dataset contains:

- Orders
- Customers
- Products
- Regions
- Sales
- Profit
- Discounts
- Shipping Information

---

# Data Modeling

A Star Schema model was implemented for efficient analytics.

### Fact Table

- fact_sales

### Dimension Tables

- dim_customer
- dim_product
- dim_location
- DateTable

---

# DAX Measures

### Total Sales

```DAX
Total Sales = SUM(fact_sales[sales])
```

### Total Profit

```DAX
Total Profit = SUM(fact_sales[profit])
```

### Total Orders

```DAX
Total Orders = DISTINCTCOUNT(fact_sales[order_id])
```

### Profit Margin %

```DAX
Profit Margin % =
DIVIDE(
    [Total Profit],
    [Total Sales],
    0
) * 100
```

---

# Key Business Insights

- Technology category generated the highest sales.
- West region contributed the largest share of revenue.
- Profit margin remained above 12%.
- A small group of products generated a significant portion of total sales.
- Monthly sales showed noticeable fluctuations indicating seasonal demand patterns.

---

# Business Value

This dashboard helps stakeholders:

- Track sales performance.
- Monitor profitability.
- Analyze customer segments.
- Compare regional performance.
- Identify top-selling products.
- Support data-driven business decisions.

---

# Folder Structure

```text
RetailIQ-Business-Analytics/
│
├── dashboard/
│   └── RetailIQ_Dashboard.pbix
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── database/
│   ├── schema.sql
│   ├── tables.sql
│   └── stored_procedures.sql
│
├── etl/
│   ├── extract.py
│   ├── transform.py
│   ├── load.py
│   └── profile_data.py
│
├── sql/
│   ├── basic_queries.sql
│   ├── intermediate_queries.sql
│   ├── advanced_queries.sql
│   └── business_questions.sql
│
├── reports/
│   └── business_insights_report.pdf
│
├── Screenshots/
│   ├── star_schema_model.png
│   ├── dashboard-overview.png
│   ├── kpi-summary.png
│   ├── monthly-sales-trend.png
│   ├── top-products.png
│   ├── category-region-analysis.png
│   └── west-region-filter.png
│
└── README.md
```

