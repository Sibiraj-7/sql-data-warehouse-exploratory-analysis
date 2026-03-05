# Exploratory Data Analysis on Sales Data Warehouse (SQL Server)

This project focuses on performing **Exploratory Data Analysis (EDA)** on a modern data warehouse built in SQL Server.  
The analysis explores customer behavior, product performance, and sales trends using SQL-based analytical queries.

The goal of this project is to uncover patterns, understand data distributions, and generate business insights from the dimensional model.

---
## ⚙️ Prerequisites

To run the analysis scripts, the following setup is required:

- **SQL Server**
- **SQL Server Management Studio (SSMS)**
- The **Modern Data Warehouse** created in the previous project
- Access to the fact and dimension tables used for analysis

This repository performs exploratory analysis on the data warehouse built in the project:

👉 [Modern Data Warehouse using SQL Server (Medallion Architecture)](https://github.com/Sibiraj-7/modern-data-warehouse-sql-server)

---

## 🏗️ Data Source

The analysis is performed on a **Data Warehouse** designed using a **Star Schema** model.

Main tables involved:

- **fact_sales** – transactional sales data
- **dim_customers** – customer information
- **dim_products** – product attributes

These tables allow efficient analytical queries across multiple business dimensions.

---

## 🎯 Objectives of the Analysis

The exploratory analysis aims to:

- Understand the structure and distribution of warehouse data
- Identify key business metrics and trends
- Analyze product and customer performance
- Explore sales behavior across time and categories
- Generate insights useful for business decision-making

---

## 📊 Types of Analysis Performed

The analysis is divided into several SQL modules, each focusing on a specific analytical objective.

---

### 1️⃣ Database Exploration

**File:** `Database Exploration.sql`

This analysis examines the overall structure of the database.

Key explorations include:

- Listing all tables in the warehouse
- Inspecting column structures
- Understanding data types
- Verifying schema organization

Purpose:
- Familiarize with the warehouse structure before performing deeper analysis.

---

### 2️⃣ Dimension Exploration

**File:** `Dimension Exploration.sql`

This step investigates the dimension tables to understand descriptive attributes.

Analysis includes:

- Customer attributes
- Product categories and subcategories
- Geographic or demographic attributes (if present)

Purpose:
- Understand business dimensions that drive analytical insights.

---

### 3️⃣ Date Exploration

**File:** `Date Exploration.sql`

This analysis examines date-related fields to understand temporal coverage.

Key checks include:

- Minimum and maximum order dates
- Date distribution
- Identifying missing or unusual date values

Purpose:
- Ensure reliable time-based analysis.

---

### 4️⃣ Measures Exploration

**File:** `Measures Exploration.sql`

This section focuses on the numerical measures in the fact table.

Measures explored include:

- Sales amount
- Quantity sold
- Price

Purpose:
- Understand magnitude and distribution of key business metrics.

---

### 5️⃣ Magnitude Analysis

**File:** `Magnitude Analysis.sql`

This analysis evaluates the overall scale of the business data.

Examples:

- Total sales revenue
- Total orders
- Total quantity sold

Purpose:
- Understand the overall business size and activity level.

---

### 6️⃣ Ranking Analysis

**File:** `Ranking Analysis.sql`

Ranking analysis identifies top and bottom performing entities.

Examples:

- Top performing products
- Top customers by revenue
- Best selling product categories

Purpose:
- Identify key contributors to revenue.

---

### 7️⃣ Change Over Time Analysis

**File:** `Change over time Analysis.sql`

This analysis evaluates how business metrics evolve over time.

Examples:

- Monthly sales trends
- Yearly revenue growth
- Order volume changes over time

Purpose:
- Identify growth patterns and seasonal trends.

---

### 8️⃣ Cumulative Analysis

**File:** `Cumulative Analysis.sql`

Cumulative analysis tracks metrics as they accumulate over time.

Examples:

- Running total of sales
- Moving average

Purpose:
- Understand long-term performance progression.

---

### 9️⃣ Part-to-Whole Analysis

**File:** `Part to Whole Analysis.sql`

This analysis examines how different components contribute to the total.

Examples:

- Revenue contribution by category
- Sales share by product type

Purpose:
- Understand relative importance of different segments.

---

### 🔟 Performance Analysis

**File:** `Performance Analysis.sql`

Performance analysis evaluates how entities perform relative to each other.

Examples:

- Customer spending patterns
- Product sales performance
- Category level performance comparisons

Purpose:
- Identify strong and weak business segments.

---

### 1️⃣1️⃣ Data Segmentation

**File:** `Data Segmentation.sql`

This analysis segments customers or products into meaningful groups.

Examples:

- VIP customers
- Regular customers
- New customers

Purpose:
- Understand behavioral patterns and customer value.

---

### 1️⃣2️⃣ Reporting Queries

**File:** `Reporting.sql`

This section contains queries designed to generate business reports.

Examples:

- Customer activity summaries
- Product sales summaries

Purpose:
- Provide business-ready insights derived from warehouse data.

---
