-- Customer staging table
CREATE TABLE IF NOT EXISTS
`amazon-migration-cloud-v1.sales_stg_ds.customer_stg`
(
    customer_id STRING,
    customer_name STRING,
    city STRING
);


-- ETL audit log table
CREATE TABLE IF NOT EXISTS
`amazon-migration-cloud-v1.sales_stg_ds.etl_audit_log`
(
    audit_id STRING,
    job_name STRING,
    source_file_name STRING,
    source_bucket STRING,
    target_table STRING,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    records_read INT64,
    records_loaded INT64,
    records_rejected INT64,
    job_status STRING,
    error_message STRING,
    created_at TIMESTAMP
);