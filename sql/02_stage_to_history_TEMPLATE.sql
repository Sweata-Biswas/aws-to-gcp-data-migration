-- Create customer history table
CREATE TABLE IF NOT EXISTS
`amazon-migration-cloud-v1.sales_hist_ds.customer_hist`
(
    customer_id INT64,
    customer_name STRING,
    city STRING,
    load_TS TIMESTAMP
);


-- Transform staging data into history
INSERT INTO
`amazon-migration-cloud-v1.sales_hist_ds.customer_hist`

SELECT
    SAFE_CAST(TRIM(customer_id) AS INT64) AS customer_id,
    TRIM(customer_name) AS customer_name,
    TRIM(city) AS city,
    CURRENT_TIMESTAMP() AS load_TS

FROM
`amazon-migration-cloud-v1.sales_stg_ds.customer_stg`;