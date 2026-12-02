# Delivery Service Management System
**CASE 07 — Жеткізу қызметі**

A PostgreSQL database project for an urban courier and express delivery service.

## Project scope
The system supports customer and address management, order intake, courier and vehicle assignment, delivery-zone pricing, delivery status tracking, payments, courier shifts, customer feedback, and delivery issue recording.

## Technology
- PostgreSQL 14+
- SQL (DDL, DML, joins, aggregation, CASE expressions)
- CSV query-result examples

## Repository structure
```text
delivery-service-management-system/
├── README.md
├── docs/
│   ├── project_brief.md
│   ├── database_documentation.md
│   ├── erd.png
│   └── final_report.pdf
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_constraints.sql
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_filtering.sql
│   ├── 03_aggregation.sql
│   ├── 04_joins.sql
│   ├── 05_case_update_delete.sql
│   └── 06_business_analysis.sql
├── results/
│   ├── query_results/
│   └── analysis_summary.md
└── presentation/
    └── final_presentation.pdf
```

## Run the project
Run the scripts in this order in pgAdmin or `psql`:

1. `database/01_create_tables.sql`
2. `database/02_insert_data.sql`
3. `database/03_constraints.sql`
4. Execute the query files in `queries/`.

Example:
```bash
psql -U postgres -d delivery_db -f database/01_create_tables.sql
psql -U postgres -d delivery_db -f database/02_insert_data.sql
psql -U postgres -d delivery_db -f database/03_constraints.sql
```

Create the database first:
```sql
CREATE DATABASE delivery_db;
```

## Main business questions
- What is the average delivery duration?
- Which couriers complete the most deliveries?
- What percentage of orders are delayed?
- Which delivery zones generate the most demand?
- How much revenue is collected by payment method?
- What is the customer feedback rating by courier?

## Notes
The included records are fictional sample data for educational and testing purposes. Delivery duration and delay thresholds are defined in the business-analysis queries. The project does not connect to live GPS, maps, payment gateways, or courier mobile applications.
=======
# Delivery-Service-Management-System
33aea542417aff29ac0ab8a47831caa52a487813
