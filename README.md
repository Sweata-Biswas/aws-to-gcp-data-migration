# AWS to GCP Data Migration

## Project Overview
This is a hands-on Data Engineering practice project demonstrating the migration of customer data from a local/AWS-style source environment into Google Cloud Platform (GCP).

The project implements a batch data pipeline using Google Cloud Storage and BigQuery.

## Architecture

Source CSV  
↓  
Google Cloud Storage (Landing Zone)  
↓  
BigQuery Staging Layer  
↓  
BigQuery History Layer  
↓  
Archive Layer  
↓  
BigQuery Views (PII, Non-PII and Reporting)

## GCP Services Used
- Google Cloud Storage (GCS)
- BigQuery
- BigQuery SQL
- Google Cloud SDK
- bq command-line tool

## GCP Project Details
- Project ID: `amazon-migration-cloud-v1`
- Staging Dataset: `sales_stg_ds`
- History Dataset: `sales_hist_ds`
- Views Dataset: `sales_views_ds`

## Key Implementation Areas
1. Source CSV preparation and GCS landing.
2. BigQuery staging table creation.
3. Data ingestion using the `bq load` command.
4. Data transformation from staging to history.
5. Data validation and record-count reconciliation.
6. Audit and control table design.
7. Historical data archival.
8. PII, Non-PII and reporting views.

## Repository Structure
- `architecture/` – Pipeline architecture diagrams.
- `docs/` – Project documentation and implementation guide.
- `sql/` – BigQuery DDL, DML and view queries.
- `scripts/` – GCP CLI commands and scripts.
- `validation/` – Data quality and reconciliation queries.

## Project Status
Foundational migration workflow implemented as a hands-on practice project. Refer to the documentation and individual SQL files for implementation details and verification status.

## Disclaimer
This is a self-developed practice project for learning and demonstrating GCP Data Engineering concepts. It is not a representation of an actual Amazon production migration.