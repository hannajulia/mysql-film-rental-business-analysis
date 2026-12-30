# Film Rental Business Analysis Using MySQL

## Project Overview

This project demonstrates the use of MySQL for analyzing film rental business operations using the Sakila sample database. It focuses on extracting meaningful insights from relational data to evaluate customer behavior, film popularity, inventory activity, revenue trends, and store performance.

The project answers 16 business questions using basic, intermediate, and advanced SQL techniques.

## Project Objectives

- Evaluate overall business performance through key performance indicators.
- Identify high-value and frequently renting customers.
- Analyze film popularity and category-level revenue.
- Examine inventory activity and films without rental records.
- Compare revenue and operational performance across stores and employees.
- Analyze revenue trends and customer spending segments.

## Dataset Description

| Attribute | Description |
|---|---|
| Database | Sakila Sample Database |
| Database Management System | MySQL 8.0 |
| Development Tool | MySQL Workbench |
| Industry | Film Rental |
| Rental Reporting Period | May 2005 – February 2006 |
| Customers | 599 |
| Films | 1,000 |
| Rental Records | 16,044 |
| Payment Records | 16,044 |
| Inventory Copies | 4,581 |
| Film Categories | 16 |
| Stores | 2 |

## Tools and SQL Techniques

- MySQL
- MySQL Workbench
- SELECT, WHERE, ORDER BY, and LIMIT
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- CASE WHEN and conditional aggregation
- Date functions
- Window functions: LAG, DENSE_RANK, NTILE, and SUM OVER
- Data validation and revenue reconciliation

## Analysis Methodology

1. **Database Exploration:** Examined database tables, relationships, record counts, and reporting periods.
2. **Data Validation:** Checked payment amounts, missing return dates, and potential data quality concerns.
3. **KPI Analysis:** Calculated overall revenue, rentals, customers, films, and average payment values.
4. **Customer Analysis:** Evaluated spending, rental frequency, repeat rental behavior, and geographic revenue distribution.
5. **Film and Inventory Analysis:** Identified popular films, leading categories, films without rentals, and rental activity relative to inventory.
6. **Revenue and Operational Analysis:** Evaluated monthly revenue, store performance, employee performance, and peak rental hours.
7. **Advanced SQL Analysis:** Calculated monthly revenue growth, cumulative revenue, category rankings, and customer spending segments.

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Revenue | 67,406.56 |
| Total Rentals | 16,044 |
| Total Customers | 599 |
| Total Films | 1,000 |
| Average Payment | 4.20 |
| Average Revenue per Paying Customer | 112.53 |

## Business Questions

### Customer Analysis

1. Who are the top 10 highest-spending customers?
2. Who are the top 10 most active customers?
3. What percentage of customers are repeat renters?
4. Which customer cities generate the highest revenue?

### Film and Inventory Analysis

5. What are the top 10 most rented films?
6. Which film categories generate the highest revenue and rental demand?
7. Which films have never been rented?
8. Which films have the highest rental frequency per inventory copy?

### Revenue and Operational Analysis

9. How does monthly revenue change over time?
10. Which store generates the highest revenue?
11. How does staff performance compare?
12. What are the peak rental hours?

### Advanced SQL Analysis

13. What is the month-over-month revenue growth rate?
14. How much revenue has accumulated over time?
15. Which films rank highest in revenue within each category?
16. How are customers distributed across spending segments?

## Key Findings

### Customer Behavior

- Karl Seal was the highest-spending customer, with total spending of 221.55.
- Eleanor Hunt was the most active customer, completing 46 rentals.
- All 599 customers recorded more than one rental during the observed period.
- The highest-spending customer segment contained 150 customers and contributed 32.45% of total revenue.

### Film and Inventory Performance

- Bucket Brotherhood was the most rented film, with 34 rental transactions.
- Sports was the highest-performing film category, generating 5,314.21 in revenue from 1,179 rentals.
- A total of 42 films had no rental activity. All 42 also had no recorded inventory copies, meaning their lack of rentals cannot be attributed directly to low demand.

### Revenue Performance

- July 2005 recorded the highest monthly revenue at 28,368.91.
- Store 2 in Woodridge, Australia, generated 33,924.06, representing 50.33% of total revenue.
- Store 1 in Lethbridge, Canada, generated 33,482.50, representing 49.67% of total revenue.
- Revenue was nearly evenly distributed between the two stores.

### Operational Performance

- Mike Hillyer processed the highest number of rentals, with 8,040 transactions.
- Jon Stephens processed payments totaling 33,924.06, the highest recorded payment revenue among staff.
- The peak recorded rental hour was 3:00 PM, with 887 rentals.

### Data Quality Findings

- No missing or negative payment amounts were identified.
- A total of 24 zero-value payment records were retained for analysis.
- Of the 16,044 rentals, 183 had no recorded return date.
- Revenue and rental totals reconciled across the major analyses.

## Business Recommendations

- Consider demand-based inventory planning for frequently rented films and popular categories.
- Investigate the availability and potential demand of catalog films without inventory.
- Develop targeted customer engagement strategies based on spending and rental behavior.
- Review staffing requirements during peak rental hours using additional operational information.
- Monitor store-level and category-level revenue trends to support business planning.
- Investigate periods without recorded transactions before interpreting monthly revenue changes.

## SQL Scripts

| File | Description |
|---|---|
| [01_database_exploration.sql](sql/01_database_exploration.sql) | Database exploration and data quality checks |
| [02_business_kpi_analysis.sql](sql/02_business_kpi_analysis.sql) | Overall business performance indicators |
| [03_customer_analysis.sql](sql/03_customer_analysis.sql) | Customer spending, rental behavior, and location analysis |
| [04_film_inventory_analysis.sql](sql/04_film_inventory_analysis.sql) | Film popularity, category performance, and inventory analysis |
| [05_revenue_store_analysis.sql](sql/05_revenue_store_analysis.sql) | Revenue trends, stores, staff, and peak hours |
| [06_advanced_sql_analysis.sql](sql/06_advanced_sql_analysis.sql) | Growth calculations, running totals, rankings, and segmentation |

## Query Results

The [results](results/) folder contains 21 exported CSV files documenting the database exploration, validation, KPI calculations, and business analysis results.

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Download and import the Sakila sample database from MySQL's official sample database documentation.
3. Open the SQL scripts in MySQL Workbench.
4. Execute the scripts in numerical order.
5. Compare the query outputs with the exported CSV results.

## Limitations

- Sakila is an educational sample database rather than a live commercial dataset.
- Payment records are available for only five observed months within the reporting period.
- Month-over-month growth is calculated only between consecutive calendar months.
- Partial reporting months may affect revenue comparisons.
- Repeat rental behavior does not establish long-term customer retention.
- The database does not provide sufficient cost or expense information to calculate business profitability.
- Staff revenue and rental volumes do not independently establish employee efficiency.

## Acknowledgment

This project uses the Sakila sample database provided by MySQL. The business analysis was inspired by DataSense Analytics training materials and developed as part of my personal data analytics portfolio.

## Author

**Hanna Julia Javier**

BS Information Technology – Major in Information Management

Aspiring Data Analyst
