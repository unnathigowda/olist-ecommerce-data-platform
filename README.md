# Olist E-Commerce Data Platform & Business Intelligence

An end-to-end data engineering and business intelligence project built using **AWS, dbt Core, Amazon Athena, and Power BI**. This project transforms raw Brazilian e-commerce data into structured, tested analytical models and business-ready reporting datasets.

## Project Overview

The project uses the Olist Brazilian E-Commerce dataset to build a cloud-based analytical data platform. Raw datasets are stored in Amazon S3, queried through Amazon Athena, transformed using dbt, and prepared for business intelligence reporting in Power BI.

The goal is to demonstrate practical data engineering skills, including data ingestion, transformation, modelling, testing, data quality validation, and analytics.

## Architecture

**Data flow:**

1. **Amazon S3** – Stores the raw Olist source datasets.
2. **AWS Glue Data Catalog** – Maintains metadata and table definitions.
3. **Amazon Athena** – Provides serverless SQL querying over the S3 data.
4. **dbt Core** – Builds staging, intermediate, core, and reporting models.
5. **Power BI** – Connects to the analytical datasets for business intelligence and visualisation.

## Technology Stack

| Technology | Purpose |
|---|---|
| Amazon S3 | Cloud data storage |
| AWS Glue Data Catalog | Metadata management |
| Amazon Athena | Serverless SQL querying |
| dbt Core | Data transformation and modelling |
| SQL | Data cleaning and transformation |
| Python | Data preparation and supporting tasks |
| Power BI | Business intelligence and dashboards |
| Git & GitHub | Version control |

## Data Modelling

The dbt project follows a layered modelling approach:

- **Staging:** Standardises and prepares raw source data.
- **Intermediate:** Builds reusable transformation logic and enriches order item data.
- **Core marts:** Creates fact and dimension tables for analytical use.
- **Reporting marts:** Produces business-focused datasets for reporting.

### Core models

**Fact tables**
- `fact_order_items`
- `fact_payments`
- `fact_reviews`

**Dimension tables**
- `dim_orders`
- `dim_customers`
- `dim_products`
- `dim_sellers`
- `dim_date`

### Reporting models
- `rpt_sales_performance`
- `rpt_product_performance`
- `rpt_seller_performance`
- `rpt_payment_analysis`
- `rpt_customer_reviews`

## Data Quality & Testing

Data quality was incorporated into the transformation workflow using dbt tests.

- Built 23 dbt models.
- Executed 111 dbt tests.
- Successfully completed the full dbt build with **134 PASS, 0 WARN, and 0 ERROR** results.
- Implemented data validation and reconciliation checks for key analytical outputs.
- Validated reporting metrics against the underlying transformed datasets.

## Key Results

| Metric | Result |
|---|---:|
| Orders | 99,441 |
| Order items | 112,650 |
| Products | 32,951 |
| Sellers | 3,095 |
| Total item value | R$15,843,553.24 |
| Total payment value | R$16,008,872.12 |

## Power BI Dashboard

The Power BI dashboard provides an overview of e-commerce performance, including:

- Total orders
- Total item value
- Active customers
- Average review score
- Monthly sales trends
- Order status distribution

The dashboard connects to the analytical data models through the Amazon Athena ODBC connector.

## Repository Structure

```text
olist_data_platform/
├── models/
│   ├── staging/
│   ├── intermediate/
│   └── marts/
│       ├── core/
│       └── reporting/
├── tests/
├── macros/
├── analyses/
├── seeds/
├── snapshots/
├── dbt_project.yml
├── packages.yml
├── package-lock.yml
└── README.md
```

## Running the dbt Project

After configuring the required AWS credentials and dbt profile locally:

```bash
dbt deps
dbt debug
dbt build
dbt docs generate
```

**Note:** AWS credentials and local `profiles.yml` configuration are not included in this repository.

## Project Outcomes

This project demonstrates the ability to:

- Build a cloud-based analytical data pipeline using AWS.
- Transform raw datasets into structured analytical models.
- Apply dimensional modelling concepts using fact and dimension tables.
- Implement automated data quality testing with dbt.
- Reconcile business metrics across transformation layers.
- Connect cloud-based analytical datasets to Power BI.
- Manage and document a data engineering project using Git and GitHub.

---

**Project:** Olist E-Commerce Data Platform  
**Focus:** Data Engineering | Cloud Data Warehousing | SQL | dbt | Business Intelligence
