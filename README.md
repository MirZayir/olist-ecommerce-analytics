# Brazilian E-Commerce Analytics | Olist

An end-to-end data analytics case study examining 99,441 Brazilian e-commerce orders from 2016–2018 using Excel, Python, SQLite and Power BI.

The project explores sales performance, product categories, regional demand, delivery reliability, customer satisfaction and repeat purchasing.

## Dashboard Preview

![Olist Power BI Dashboard](dashboard_preview.png)

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Delivered Item Value | R$ 13,221,498.11 |
| On-Time Delivery Rate | 93.23% |
| Average Review Score | 4.16 / 5 |
| Unique Purchasing Customers | 93,358 |
| Repeat Purchasing Customers | 2,801 |
| Repeat Purchase Rate | 3.00% |

## Business Findings

- Health and Beauty was the highest-value delivered product category, generating approximately R$ 1.23 million in merchandise value.
- Watches and Gifts ranked second at approximately R$ 1.17 million.
- On-time deliveries received an average review score of 4.29, compared with 2.27 for late deliveries.
- Only 3% of customers with delivered orders made multiple purchases during the observed period.
- November 2017 recorded approximately R$ 987,765 in delivered merchandise value, the highest monthly value in the analysis.

## Business Recommendations

- Investigate logistics bottlenecks associated with late deliveries and lower customer satisfaction.
- Evaluate customer re-engagement strategies to encourage repeat purchasing.
- Investigate inventory and marketing opportunities in high-performing product categories.
- Examine regional demand before allocating additional logistics resources.

These recommendations represent opportunities for further investigation rather than experimentally validated causal conclusions.

## Technical Stack

- Excel: Initial data auditing and inspection.
- Python: Automated CSV ingestion and SQL execution.
- SQLite: Relational analysis and data quality validation.
- Power BI: Interactive reporting and data visualization.
- DAX: Business measures and KPI calculations.
- Git and GitHub: Version control and documentation.

## Analytical Workflow

1. Acquire the original relational CSV dataset.
2. Inspect missing values, identifiers and data structure.
3. Import nine CSV files into SQLite using Python.
4. Execute SQL queries and data quality checks.
5. Build relational data models in Power BI.
6. Create DAX measures and interactive visualizations.
7. Compare SQL results with displayed Power BI KPIs.
8. Document findings, assumptions and limitations.

## Data Quality Validation

| Check | Result |
|---|---:|
| Total order records | 99,441 |
| Unique order IDs | 99,441 |
| Duplicate order IDs | 0 |
| Orphaned order items | 0 |
| Delivered orders missing actual delivery dates | 8 |
| Orders with multiple reviews | 547 |

Multiple reviews are aggregated at the order level before calculating average review scores.

Delivered orders without valid delivery dates are excluded from the on-time delivery calculation.

## KPI Definitions

- **Delivered Item Value:** Sum of item prices associated with delivered orders, expressed in Brazilian Real (BRL). Excludes freight and should not be interpreted as recognized accounting revenue.
- **Delivered Orders:** Distinct order IDs with delivered status.
- **On-Time Delivery Rate:** Percentage of eligible delivered orders completed on or before the estimated calendar delivery date.
- **Average Review Score:** Average of order-level review scores, giving equal weight to reviewed orders.
- **Repeat Purchase Rate:** Percentage of unique customers with more than one delivered order within the observed period.

## Dataset

Brazilian E-Commerce Public Dataset by Olist.

Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains anonymized historical e-commerce records from Brazil between 2016 and 2018.

Raw CSV files and generated SQLite databases are not tracked in Git. Refer to the original dataset page for licensing and usage conditions.

## Repository Structure

    olist-ecommerce-analytics/
    ├── data/                         # Local CSV files
    ├── .gitignore
    ├── setup_database.py
    ├── run_analysis.py
    ├── analysis.sql
    ├── results.txt
    ├── Olist_Ecommerce_Analysis.pbix
    ├── dashboard_preview.png
    └── README.md

## Reproduce the SQL Analysis

Requirements:

- Python 3.9 or newer.
- SQLite with window function support.
- Original Olist CSV dataset.
- Power BI Desktop for viewing the interactive report.

No third-party Python packages are required.

### 1. Clone the repository

    git clone https://github.com/MirZayir/olist-ecommerce-analytics.git
    cd olist-ecommerce-analytics

### 2. Download the dataset

Download the original dataset from Kaggle and extract all nine CSV files into a folder named data inside the repository.

### 3. Create the SQLite database

    python setup_database.py

This imports all nine CSV tables and creates olist.db.

The script refuses to overwrite an existing database. Rename or back up an existing database before recreating it.

### 4. Execute the analysis

    python run_analysis.py

To save the results:

    python run_analysis.py > results.txt

### 5. Explore the Power BI dashboard

Open Olist_Ecommerce_Analysis.pbix in Power BI Desktop.

If refreshing the underlying data, update the original data source paths to point to your local dataset folder.

## SQL Techniques Demonstrated

- INNER JOIN and LEFT JOIN.
- Common Table Expressions (CTEs).
- Window functions.
- Conditional aggregation.
- Distinct counting.
- Date-based analysis.
- Missing-value handling.
- Order-level review aggregation.
- Relational data quality validation.

## Limitations

- Historical observations may not represent current market conditions.
- Repeat purchasing is measured only within the available observation period.
- Missing reviews may introduce selection bias.
- Associations between delivery performance and customer ratings do not establish causation.
- Displayed Power BI metrics are rounded.
- The SQL delivery comparison and overall Power BI review measure have slightly different eligibility filters.
- Raw dataset availability depends on the original publisher.

## Author

**Mir Zayir Shabir**

MCA Graduate | Data Analytics | Business Intelligence

[LinkedIn](https://www.linkedin.com/in/mirzayir/) |
[GitHub](https://github.com/MirZayir)
