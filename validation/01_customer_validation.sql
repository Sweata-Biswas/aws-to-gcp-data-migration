-- Check staging record count
SELECT COUNT(*) AS total_records
FROM `amazon-migration-cloud-v1.sales_stg_ds.customer_stg`;


-- Check for NULL customer IDs
SELECT *
FROM `amazon-migration-cloud-v1.sales_stg_ds.customer_stg`
WHERE customer_id IS NULL;


-- Check duplicate customer IDs
SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM `amazon-migration-cloud-v1.sales_stg_ds.customer_stg`
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- Check audit records
SELECT *
FROM `amazon-migration-cloud-v1.sales_stg_ds.etl_audit_log`
ORDER BY created_at DESC;