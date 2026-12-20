# E-Commerce Analytics Engineering with Snowflake & dbt

An end-to-end Analytics Engineering portfolio project demonstrating how raw business data can be transformed into structured, tested, and analytics-ready data models using **Snowflake, dbt Core, SQL, and GitHub Actions**.

## Project Overview

This project implements a modular ELT workflow in Snowflake. It applies dbt best practices to organize transformations, maintain data quality, track historical changes, and prepare analytical models for downstream reporting and business intelligence.

The project combines e-commerce analytics models with personnel-related analytical models to demonstrate reusable data transformation and modeling techniques.

## Architecture
The following diagram illustrates the project's ELT architecture, including data transformation layers, historical tracking, data quality checks, and CI automation.

Power BI and Tableau are shown as potential downstream analytics tools. They are not currently integrated into this project.
![E-Commerce Analytics Engineering Architecture](architecture.png)


### Data Layers

| Layer | Purpose |
|---|---|
| RAW | Source data stored in Snowflake |
| STAGING | Initial cleaning, renaming, casting, and standardization |
| INTERMEDIATE | Reusable transformations, joins, and business logic |
| MARTS | Final analytical models for reporting and BI |

## Project Implementation

The current project contains:

- **16 dbt models**
- **2 dbt snapshots**
- **1 seed**
- **18 data tests**
- **5 declared sources**

### 1. Data Modeling

The project uses modular SQL models and dbt's `ref()` and `source()` functions to manage dependencies and transformations.

Examples of analytical models:

- `fct_sales`
- `fct_customer_sales`
- `fct_customer_orders`
- `fct_personel`
- `dim_personel`

### 2. Historical Data Tracking

Two dbt snapshots demonstrate historical change tracking:

- `customer_snapshot`
- `customer_timestamp_snapshot`

These implement snapshot strategies to preserve historical customer information and demonstrate Slowly Changing Dimension Type 2 (SCD Type 2) concepts.

### 3. Data Quality

The project includes 18 data tests using dbt testing capabilities, including:

- `not_null`
- `unique`
- `relationships`
- `accepted_values`

Source freshness checks are also configured to monitor the freshness of source data.

### 4. Advanced dbt Features

The project also demonstrates:

- Reusable SQL transformations
- Custom macros
- `dbt_utils`
- Surrogate key generation
- Dynamic column selection
- Seeds for reference data
- Model selectors
- Custom schema generation

## CI Automation with GitHub Actions

A GitHub Actions workflow automatically validates the dbt project when code is pushed to the `main` branch or a pull request targets `main`.

The CI workflow includes:

1. Installing dbt Core and the Snowflake adapter
2. Installing dbt dependencies
3. Running `dbt parse`
4. Running `dbt compile --no-introspect`
5. Running `dbt test`

Snowflake credentials are stored as GitHub Actions Secrets rather than being hardcoded in the repository.

**Note:** The current implementation covers Continuous Integration (CI). Automated deployment to a separate Production environment (CD) has not yet been configured.

## Technology Stack

| Technology | Purpose |
|---|---|
| Snowflake | Cloud data warehouse |
| dbt Core | Data transformation and modeling |
| dbt-snowflake | Snowflake adapter |
| SQL | Data transformation |
| Jinja | Reusable dbt logic and templating |
| Git | Version control |
| GitHub | Source code management |
| GitHub Actions | Continuous Integration |

## Getting Started


### Prerequisites

- Python 3.11 or later
- dbt Core 1.12.6
- dbt-snowflake 1.12.4
- A Snowflake account with the required permissions

### Installation

Install dbt Core and the Snowflake adapter:

```bash
python -m pip install dbt-core==1.12.6 dbt-snowflake==1.12.4
```

Install project dependencies:

```bash
dbt deps
```

Configure your Snowflake connection in your local dbt profile (`profiles.yml`).

### Project Validation

Check the Snowflake connection:

```bash
dbt debug
```

Parse the dbt project:

```bash
dbt parse
```

Compile SQL models:

```bash
dbt compile
```

Run data quality tests:

```bash
dbt test
```

**Important:** Commands that execute queries against Snowflake may consume warehouse credits. Review your target and warehouse settings before running models, snapshots, seeds, or tests.

## Skills Demonstrated

- Analytics Engineering
- ELT architecture
- Snowflake data warehousing
- dbt Core and dbt-snowflake
- Modular SQL transformations
- Dimensional modeling
- Data quality testing
- SCD Type 2 and historical tracking
- Git and GitHub
- CI automation with GitHub Actions
- Secure credential management

## Project Status

The project has an implemented dbt transformation workflow and an automated CI validation process. Production deployment and a separate Production environment are potential future enhancements.

## Author

**Metin Yüksel**

Analytics Engineering | SQL | Snowflake | dbt | Power BI

[GitHub Profile](https://github.com/yazilimciogretmen35)

---

This repository is an evolving portfolio project focused on practical Analytics Engineering skills and modern data transformation practices.
