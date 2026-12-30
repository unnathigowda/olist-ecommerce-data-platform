# Olist E-Commerce Data Platform & Business Intelligence

An end-to-end data engineering and business intelligence project built using **AWS, dbt Core, Amazon Athena, Python, and Power BI**.

This project transforms raw Brazilian e-commerce data into structured, tested, and business-ready analytical datasets, demonstrating how cloud technologies and modern data transformation practices can support data-driven decision-making.

## Project Overview

The project uses the Olist Brazilian E-Commerce dataset to develop a cloud-based analytical data platform.

Raw datasets are stored in Amazon S3, catalogued using AWS Glue, queried through Amazon Athena, and transformed using dbt Core. The resulting analytical models are connected to Power BI to support business reporting and visualisation.

The project covers the end-to-end data workflow, from raw data preparation and transformation to data quality testing, dimensional modelling, and business intelligence.

## Architecture

The following architecture illustrates the flow of data through the platform, from raw source datasets to business intelligence reporting.

![Olist Data Platform Architecture](images/olist-architecture.png)

**Architecture workflow:**

1. **Amazon S3** – Stores the raw Olist source datasets.
2. **AWS Glue Data Catalog** – Maintains metadata and table definitions.
3. **Amazon Athena** – Provides serverless SQL querying over data stored in S3.
4. **dbt Core** – Transforms raw data into staging, intermediate, core, and reporting models.
5. **Power BI** – Connects to the analytical datasets to create business intelligence dashboards.

## Technology Stack

| Technology | Purpose |
|---|---|
| Amazon S3 | Cloud data storage |
| AWS Glue Data Catalog | Metadata management |
| Amazon Athena | Serverless SQL querying |
| dbt Core | Data transformation and modelling |
| SQL | Data cleaning, transformation and analysis |
| Python | Data preparation and supporting tasks |
| Power BI | Business intelligence and visualisation |
| Git & GitHub | Version control and project documentation |

## Data Modelling

The dbt project follows a layered modelling approach to organise transformations and create reusable analytical datasets.

### 1. Staging Layer

Standardises and prepares raw source data for downstream transformations.

Includes staging models for:
- Orders
- Order items
- Customers
- Products
- Sellers
- Payments
- Reviews
- Other supporting datasets

### 2. Intermediate Layer

Contains reusable transformation logic and enriches order item data by combining relevant information from multiple sources.

### 3. Core Marts

Creates fact and dimension tables using dimensional modelling principles.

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

### 4. Reporting Marts

Creates business-focused datasets to support reporting and analytical requirements.

- `rpt_sales_performance`
- `rpt_product_performance`
- `rpt_seller_performance`
- `rpt_payment_analysis`
- `rpt_customer_reviews`

## Data Quality & Testing

Data quality was incorporated into the transformation workflow using dbt tests and validation checks.

The completed dbt build achieved:

| Validation | Result |
|---|---:|
| dbt models built | 23 |
| dbt tests executed | 111 |
| Total successful build results | 134 |
| Warnings | 0 |
| Errors | 0 |

Additional validation included:
- Testing key model relationships and data integrity.
- Checking for null and duplicate values where applicable.
- Validating business metrics across analytical models.
- Reconciling key reporting figures against transformed datasets.

## Key Results

The following metrics were obtained from the transformed Olist datasets.

| Metric | Result |
|---|---:|
| Orders | 99,441 |
| Order items | 112,650 |
| Products | 32,951 |
| Sellers | 3,095 |
| Total item value | R$15,843,553.24 |
| Total payment value | R$16,008,872.12 |

## Power BI Dashboard – Executive Overview

The first version of the Power BI dashboard provides a high-level overview of Olist's e-commerce performance.

![Executive Overview Dashboard](screenshots/executive-overview.png)

### Current Dashboard Features

- Total Orders
- Total Item Value
- Active Customers
- Average Review Score
- Monthly Sales Value Trend
- Order Status Distribution

### Future Enhancements

This dashboard currently represents the initial Executive Overview page. As the project evolves, I plan to expand the reporting layer and introduce additional KPIs, deeper analysis, and more interactive dashboard pages.

Planned enhancements include:

- Product performance and category-level insights.
- Seller performance and delivery analysis.
- Customer purchasing behaviour and trends.
- Payment trends and review insights.
- Additional business KPIs and analytical views.

The objective is to progressively develop this into a more comprehensive e-commerce business intelligence solution.

## Repository Structure

```text
olist_data_platform/
│
├── models/
│   ├── staging/
│   ├── intermediate/
│   └── marts/
│       ├── core/
│       └── reporting/
│
├── tests/
├── macros/
├── analyses/
├── seeds/
├── snapshots/
│
├── dbt_project.yml
├── packages.yml
├── package-lock.yml
└── README.md
```

## Running the dbt Project

To run this project locally, configure the required AWS credentials and dbt profile first.

Install dependencies:

```bash
dbt deps
```

Check the dbt connection:

```bash
dbt debug
```

Build models and execute tests:

```bash
dbt build
```

Generate dbt documentation:

```bash
dbt docs generate
```

**Note:** AWS credentials and local `profiles.yml` configuration are not included in this repository.

## Project Outcomes

This project demonstrates practical experience in:

- Building a cloud-based analytical data platform using AWS.
- Working with Amazon S3, AWS Glue, and Athena.
- Transforming raw datasets using dbt Core and SQL.
- Applying dimensional modelling concepts using fact and dimension tables.
- Implementing automated data quality tests.
- Validating and reconciling analytical business metrics.
- Connecting cloud-based analytical datasets to Power BI.
- Managing and documenting a data engineering project using Git and GitHub.

---

**Project:** Olist E-Commerce Data Platform  
**Focus:** Data Engineering | AWS | SQL | dbt | Data Warehousing | Business Intelligence
