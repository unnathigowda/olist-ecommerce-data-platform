# Olist E-Commerce Data Engineering & Analytics – Proof of Concept

An end-to-end data engineering and business intelligence proof of concept built using **AWS, dbt Core, SQL, Python and Power BI**.

This project explores how cloud-based data services and modern data transformation practices can be combined to build an analytical workflow, transforming raw e-commerce datasets into structured data models and business-ready insights.

## Project Motivation

Building on my previous professional experience in data engineering and enterprise data warehousing, I wanted to independently explore how AWS services, dbt Core and Power BI could work together in an end-to-end analytical workflow.

For this project, I chose the Olist Brazilian E-Commerce dataset and developed a proof of concept to experiment with cloud-based data storage, SQL transformations, dimensional modelling, data quality testing and business intelligence.

The objective was to extend my existing data engineering experience by working more deeply with AWS services and implementing an analytical workflow from raw datasets through to business reporting.

Rather than aiming to build a production-ready enterprise platform, I focused on implementing the core components, understanding how they integrate, and validating the results at each stage.

## Project Overview

The project follows the journey of raw e-commerce data through different stages of an analytical data workflow.

The main components include:

- Storing and organising raw datasets in Amazon S3.
- Preparing cleaned datasets and working with Parquet files.
- Managing table metadata through AWS Glue Data Catalog.
- Querying datasets using Amazon Athena.
- Building structured transformation models using dbt Core.
- Creating fact and dimension tables for analytical use.
- Developing reporting datasets for business intelligence.
- Connecting transformed datasets to Power BI through the Amazon Athena ODBC connector.

## Architecture

The following diagram illustrates the architecture implemented for this proof of concept.

![Olist Data Engineering Architecture](screenshots/olist-architecture.png)

### Architecture Workflow

1. **Data Source:** Started with nine CSV files from the Olist Brazilian E-Commerce dataset.
2. **Amazon S3:** Uploaded and organised raw datasets and prepared cleaned Parquet data.
3. **AWS Glue Data Catalog:** Created and managed table metadata and definitions.
4. **Amazon Athena:** Queried the datasets using SQL.
5. **dbt Core:** Developed staging, intermediate, core and reporting models.
6. **Power BI:** Connected to the analytical models and created an initial executive overview dashboard.

## Technology Stack

| Technology | Purpose |
|---|---|
| Amazon S3 | Cloud data storage |
| AWS Glue Data Catalog | Metadata and table management |
| Amazon Athena | Serverless SQL querying |
| dbt Core | Data transformation and modelling |
| SQL | Data cleaning, transformation and analysis |
| Python | Data preparation and supporting tasks |
| Power BI | Business intelligence and visualisation |
| Git & GitHub | Version control and project documentation |

## Dataset

The project uses the **Olist Brazilian E-Commerce Public Dataset**, which contains information about e-commerce orders, customers, products, sellers, payments, reviews and geographical locations.

The dataset includes nine primary CSV files:

- Customers
- Orders
- Order items
- Payments
- Products
- Sellers
- Reviews
- Geolocation
- Product category translation

The different datasets were explored, prepared and organised for downstream querying and transformation.

## Data Transformation & Modelling

I used dbt Core to organise the transformation workflow into multiple layers.

### 1. Staging Layer

The staging layer standardises and prepares the raw source datasets for downstream transformations.

Staging models were created for the main source entities, including:

- `stg_orders`
- `stg_order_items`
- `stg_customers`
- `stg_products`
- `stg_sellers`
- `stg_payments`
- `stg_reviews`

Additional staging models cover the supporting source datasets.

### 2. Intermediate Layer

The intermediate layer contains reusable transformation logic and combines relevant information from different source datasets.

For example:

- `int_order_items_enriched`

This model enriches order item data for downstream analytical modelling.

### 3. Core Layer

The core layer contains fact and dimension models designed to organise the data for analytical queries.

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

### 4. Reporting Layer

The reporting layer contains business-focused datasets designed to support analysis and Power BI reporting.

The reporting models include:

- `rpt_sales_performance`
- `rpt_product_performance`
- `rpt_seller_performance`
- `rpt_payment_analysis`
- `rpt_customer_reviews`

## Data Quality & Validation

An important part of the project was exploring how data quality checks could be incorporated into a dbt transformation workflow.

I implemented dbt tests and additional validation checks to assess the reliability of the analytical models.

### dbt Build Results

| Metric | Result |
|---|---:|
| dbt models built | 23 |
| dbt tests executed | 111 |
| Successful build results | 134 |
| Warnings | 0 |
| Errors | 0 |

Additional validation activities included:

- Checking model relationships and data integrity.
- Testing for null and duplicate values where applicable.
- Validating important business metrics.
- Reconciling key reporting figures against transformed datasets.
- Reviewing the consistency of outputs across analytical models.

The full dbt build completed successfully with no warnings or errors.

## Key Dataset Metrics

Some of the key metrics obtained from the transformed datasets are shown below.

| Metric | Result |
|---|---:|
| Orders | 99,441 |
| Order items | 112,650 |
| Products | 32,951 |
| Sellers | 3,095 |
| Total item value | R$15,843,553.24 |
| Total payment value | R$16,008,872.12 |

These metrics were used to validate the transformation outputs and support the initial business intelligence reporting.

## Power BI – Executive Overview

As part of the proof of concept, I connected the transformed analytical datasets to Power BI using the Amazon Athena ODBC connector.

The first dashboard page is an **Executive Overview**, designed to provide a high-level snapshot of e-commerce performance.

![Executive Overview Dashboard](screenshots/executive-overview.png)

### Current Dashboard Features

- Total Orders
- Total Item Value
- Active Customers
- Average Review Score
- Monthly Sales Value Trend
- Order Status Distribution

### Future Enhancements

The current dashboard represents the initial Executive Overview page developed as part of this proof of concept.

There is scope to expand the dashboard as the project evolves, with additional KPIs, deeper business analysis and more interactive reporting pages.

Potential enhancements include:

- Product and category performance analysis.
- Seller performance and delivery analysis.
- Customer purchasing behaviour and trends.
- Payment analysis and review insights.
- Additional business KPIs and analytical views.

The intention is to progressively expand the initial dashboard into a more comprehensive e-commerce business intelligence solution.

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

To explore and run the project locally, configure the required AWS credentials and dbt profile first.

### Install dependencies

```bash
dbt deps
```

### Test the connection

```bash
dbt debug
```

### Build models and execute tests

```bash
dbt build
```

### Generate dbt documentation

```bash
dbt docs generate
```

**Note:** AWS credentials and local `profiles.yml` configuration are not included in this repository.

## Key Learnings

Working through this project allowed me to extend my previous data engineering experience and explore additional technologies and workflows.

Some of the key areas I worked on include:

- Working with AWS cloud storage and data services.
- Exploring AWS Glue Data Catalog and Amazon Athena.
- Preparing and querying structured datasets.
- Organising SQL transformations using dbt Core.
- Implementing layered data modelling.
- Building fact and dimension tables.
- Applying automated data quality testing.
- Validating and reconciling analytical results.
- Connecting cloud-based analytical models to Power BI.
- Managing project development and version control using Git and GitHub.

---

**Project Type:** Personal Project / Proof of Concept

**Focus Areas:** Data Engineering | AWS | SQL | dbt | Data Warehousing | Data Modelling | Business Intelligence
