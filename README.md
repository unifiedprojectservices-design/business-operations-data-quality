# Business Operations & Data Quality Analyzer

## Project Overview

A SQL portfolio project analyzing fictional work-order data to evaluate operational performance, identify data-quality issues, and recommend process improvements.

This project combines SQL analysis with quality assurance, work measurement, and business operations principles.

## Dataset

- 10 fictional work orders across Maintenance, Operations, and Quality.
- Fields include work-order ID, department, planned hours, actual hours, cost, status, and defects.
- Dataset: `data/work_orders.csv`

## Key Findings

- Operations had the highest average actual hours per work order: 6.67 hours.
- Operations had the highest defect frequency: 1.67 defects per work order.
- Operations exceeded planned labor hours by 7 hours (53.85%).
- The original dataset passed the tested checks for duplicate IDs, SQL NULL values, and negative numerical values.
- Intentional invalid-data tests demonstrated that the validation queries could detect known issues.

## Skills Demonstrated

- SQL: SELECT, COUNT, SUM, AVG, GROUP BY, HAVING, ORDER BY, and CTEs.
- Operational performance and labor-hours variance analysis.
- Data-quality validation and test-case design.
- Business reporting and improvement recommendations.

## Repository Structure

- `data/work_orders.csv`: Fictional sample data.
- `sql/work_order_analysis.sql`: Analysis and validation queries.
- `reports/initial_findings.md`: Findings, test results, and recommendations.

## How to Run

1. Download `data/work_orders.csv` from this repository.
2. Open DataCamp DataLab and create a SQL-only workbook.
3. Upload `work_orders.csv` to the workbook.
4. Open `sql/work_order_analysis_datalab.sql` and copy each query into a DataLab SQL cell.
5. Run the queries individually.
6. Compare the results with `reports/initial_findings.md`.

The separate `sql/work_order_analysis.sql` file uses the `work_orders` table name for future PostgreSQL use. The DataLab version queries the CSV file directly.
The SQL file uses `work_orders` as a database table name for future PostgreSQL use. DataLab can query the uploaded CSV directly.

## Limitations and Future Development

The dataset is fictional and small. The findings demonstrate analytical techniques, not actual business performance. Planned improvements include a larger dataset, Python automation, and data visualization.

## Author

Gary Tipton

## Portfolio Focus

- SQL Data Analysis
- Quality Assurance and Data Validation
- Business Operations Analysis
- Labor-Hours Variance Analysis

## Project Files

- data/work_orders.csv
- [ql/work_order_analysis.sql
- sql/work_order_analysis_datalab.sql
- reports/initial_findings.md

## Testing Environment

DataCamp DataLab, using a fictional CSV dataset.

The project includes 11 SQL queries covering operational analysis, duplicate detection, missing-value checks, and invalid numerical values.
