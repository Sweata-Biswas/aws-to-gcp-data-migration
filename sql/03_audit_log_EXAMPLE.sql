
INSERT INTO
`amazon-migration-cloud-v1.sales_stg_ds.etl_audit_log`

(
    audit_id,
    job_name,
    source_file_name,
    source_bucket,
    target_table,
    start_time,
    end_time,
    records_read,
    records_loaded,
    records_rejected,
    job_status,
    error_message,
    created_at
)

VALUES
(
    GENERATE_UUID(),
    'customer_data_load',
    'customer_data.csv',
    'amazon-migration-cloud-v1-b07',
    'sales_stg_ds.customer_stg',
    CURRENT_TIMESTAMP(),
    CURRENT_TIMESTAMP(),
    3,
    3,
    0,
    'SUCCESS',
    NULL,
    CURRENT_TIMESTAMP()
);