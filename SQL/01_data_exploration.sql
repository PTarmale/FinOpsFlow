-- =====================================================================
-- FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine
-- File: 01_data_exploration.sql
-- Author: Member 3 (SQL Analysis)
-- Purpose: Initial schema inspection, row counts, sample checks, and
--          missing/placeholder audit for both cleaned datasets.
-- Note: Update the CSV paths below if running on a different computer.
-- =====================================================================

-- ---------------------------------------------------------------------
-- A. SERVERLESS DATASET (serverless_architecture_metrics_cleaned.csv)
-- ---------------------------------------------------------------------

-- A1. Schema & data types
DESCRIBE
SELECT *
FROM read_csv_auto('E:\FinOpsFlow\serverless_architecture_metrics_cleaned.csv');

-- A2. Sample 5 rows
SELECT *
FROM read_csv_auto('E:\FinOpsFlow\serverless_architecture_metrics_cleaned.csv')
LIMIT 5;

-- A3. Row count, uniqueness, and timestamp truncation check
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT request_id) AS unique_requests,
    COUNT(DISTINCT function_name) AS unique_functions,
    MIN(LENGTH(timestamp)) AS min_ts_len,
    MAX(LENGTH(timestamp)) AS max_ts_len
FROM read_csv_auto('E:\FinOpsFlow\serverless_architecture_metrics_cleaned.csv');

-- A4. Placeholder check (Unknown / Not Recorded)
SELECT
    SUM(CASE WHEN runtime_environment = 'Unknown' THEN 1 ELSE 0 END) AS unknown_runtime,
    SUM(CASE WHEN optimization_strategy = 'Not Recorded' THEN 1 ELSE 0 END) AS not_recorded_opt
FROM read_csv_auto('E:\FinOpsFlow\serverless_architecture_metrics_cleaned.csv');

-- ---------------------------------------------------------------------
-- B. VM CLOUD DATASET (vmCloud_data_cleaned.csv - 2M rows, 389 MB)
-- ---------------------------------------------------------------------

-- B1. Schema & data types
DESCRIBE
SELECT *
FROM read_csv_auto('E:\FinOpsFlow\vmCloud_data_cleaned.csv');

-- B2. Sample 5 rows (selected columns for readability)
SELECT
    vm_id,
    timestamp,
    ROUND(cpu_usage, 2) AS cpu,
    ROUND(power_consumption, 2) AS power,
    task_type,
    task_status
FROM read_csv_auto('E:\FinOpsFlow\vmCloud_data_cleaned.csv')
LIMIT 5;

-- B3. Row count, VM ID uniqueness, NULL timestamps, and date span
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT vm_id) AS unique_vms,
    SUM(CASE WHEN vm_id = 'Unknown' THEN 1 ELSE 0 END) AS unknown_vm_ids,
    SUM(CASE WHEN timestamp IS NULL THEN 1 ELSE 0 END) AS null_timestamps,
    CAST(MIN(timestamp) AS DATE) AS start_date,
    CAST(MAX(timestamp) AS DATE) AS end_date
FROM read_csv_auto('E:\FinOpsFlow\vmCloud_data_cleaned.csv');

-- B4. Category placeholder check ('Unknown')
SELECT
    SUM(CASE WHEN task_type = 'Unknown' THEN 1 ELSE 0 END) AS unknown_task_type,
    SUM(CASE WHEN task_priority = 'Unknown' THEN 1 ELSE 0 END) AS unknown_task_priority,
    SUM(CASE WHEN task_status = 'Unknown' THEN 1 ELSE 0 END) AS unknown_task_status
FROM read_csv_auto('E:\FinOpsFlow\vmCloud_data_cleaned.csv');

-- B5. Missing-value flag audit (*_was_missing columns)
SELECT
    SUM(cpu_usage_was_missing) AS cpu_m,
    SUM(memory_usage_was_missing) AS mem_m,
    SUM(network_traffic_was_missing) AS net_m,
    SUM(power_consumption_was_missing) AS pwr_m,
    SUM(num_executed_instructions_was_missing) AS inst_m,
    SUM(execution_time_was_missing) AS exec_m,
    SUM(energy_efficiency_was_missing) AS eff_m
FROM read_csv_auto('E:\FinOpsFlow\vmCloud_data_cleaned.csv');