@echo off

REM Project: amazon-migration-cloud-v1

REM Upload customer CSV to GCS
gcloud storage cp C:\AWS_GCP_MIGRATION\landing\customer\customer_data.csv gs://amazon-migration-cloud-v1-b07/customer/landing/

REM Verify uploaded file
gcloud storage ls gs://amazon-migration-cloud-v1-b07/customer/landing/

REM Load CSV into BigQuery staging table
bq load --source_format=CSV --skip_leading_rows=1 amazon-migration-cloud-v1:sales_stg_ds.customer_stg gs://amazon-migration-cloud-v1-b07/customer/landing/customer_data.csv customer_id:STRING,customer_name:STRING,city:STRING