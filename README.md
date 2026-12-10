# E-Commerce Analytics Engineering Project

An end-to-end analytics engineering portfolio project built with **Snowflake, dbt, SQL, and Git**.

This project demonstrates how raw e-commerce data can be transformed into reliable, tested, and analytics-ready data models using modern analytics engineering practices.

## Project Overview

The project follows a modular ELT architecture. Data is organized into multiple layers to separate raw source data, transformations, and business-facing analytical models.

### Data Architecture

```text
RAW
 │
 ▼
STAGING
 │
 ▼
INTERMEDIATE
 │
 ▼
MARTS
```

- **RAW:** Source tables loaded into Snowflake.
- **STAGING:** Initial cleaning, renaming, and standardization.
- **INTERMEDIATE:** Business logic, joins, and reusable transformations.
- **MARTS:** Analytical models designed for reporting and business intelligence.

## Technology Stack

| Technology | Purpose |
|---|---|
| Snowflake | Cloud data warehouse |
| dbt Core | Data transformation and modeling |
| SQL | Data manipulation and transformation |
| Git | Version control |
| GitHub | Source code management and portfolio |

## Key Features

### 1. Data Modeling
- Modular SQL models using `ref()`.
- Staging, intermediate, and marts layers.
- Fact and dimension modeling.
- Reusable transformations.

### 2. Incremental Models
- Incremental materialization in Snowflake.
- MERGE-based data updates.
- Unique key configuration.
- Lookback window for handling recent late-arriving records.

### 3. Snapshots and SCD Type 2
- dbt snapshots.
- Historical tracking of customer changes.
- Timestamp and check-based snapshot strategies.
- Slowly Changing Dimension Type 2 concepts.

### 4. Data Quality and Testing
- `not_null` tests.
- `unique` tests.
- `relationships` tests.
- Source freshness monitoring.

### 5. Advanced dbt Features
- Custom macros.
- `dbt_utils` package.
- Surrogate key generation.
- Dynamic column selection with `dbt_utils.star`.
- Custom schema generation.
- Model selectors.
- Seeds and seed-based reference data.

## Project Structure

```text
dbt-ecommerce-analytics/
│
├── analyses/
├── macros/
├── models/
│   ├── staging/
│   ├── intermediate/
│   └── marts/
├── seeds/
├── snapshots/
├── tests/
│
├── dbt_project.yml
├── packages.yml
├── package-lock.yml
├── selectors.yml
└── README.md
```

## Example Analytical Models

Some of the analytical models developed in this project include:

- `fct_sales`
- `fct_customer_sales`
- `fct_customer_orders`
- `fct_personel`
- `dim_personel`

These models demonstrate fact and dimension modeling, aggregation, and analytical transformations.

## Getting Started

### Prerequisites

- Python
- dbt Core
- dbt-snowflake adapter
- Snowflake account

### Installation

Install dbt Core and the Snowflake adapter:

```bash
pip install dbt-core dbt-snowflake
```

Install project dependencies:

```bash
dbt deps
```

Configure your Snowflake connection in your local dbt `profiles.yml` file.

### Run the Project

Check the connection:

```bash
dbt debug
```

Run models:

```bash
dbt run
```

Run data quality tests:

```bash
dbt test
```

Build models and run tests:

```bash
dbt build
```

## Learning Objectives

This project was developed to gain practical experience in:

- Modern ELT workflows.
- Cloud data warehousing with Snowflake.
- Analytics engineering with dbt.
- Dimensional data modeling.
- Incremental data processing.
- Historical data tracking with snapshots.
- Data quality and testing.
- Version control with Git and GitHub.

## Author

**Metin Yüksel**

Analytics Engineering | SQL | Snowflake | dbt | Power BI

GitHub: [@yazilimciogretmen35](https://github.com/yazilimciogretmen35)

---

*This repository is an evolving portfolio project. New models and analytics engineering practices will be added as the project develops.*