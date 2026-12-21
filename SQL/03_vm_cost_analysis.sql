-- =====================================================================
-- FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine
-- File: 03_vm_cost_analysis.sql
-- Author: Member 3 (SQL Analysis)
-- Dataset: vmCloud_data_cleaned.csv (2,000,000 rows, 19 columns)
-- Note: Update the CSV path below if running on a different computer.
--       No direct USD cost column exists in this dataset; analysis
--       focuses on power consumption, resource usage, energy efficiency,
--       and data quality audit.
-- =====================================================================

-- 0. Create a DuckDB View (avoids loading the 389 MB CSV into RAM)
CREATE OR REPLACE VIEW vm_metrics AS
SELECT *
FROM read_csv_auto('E:\FinOpsFlow\vmCloud_data_cleaned.csv');

-- Inspect column names and data types
DESCRIBE vm_metrics;

-- 1. Dataset Overview & Date Range Check
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT vm_id) AS unique_vms,
    CAST(MIN(timestamp) AS DATE) AS start_date,
    CAST(MAX(timestamp) AS DATE) AS end_date,
    ROUND(AVG(power_consumption), 2) AS avg_power
FROM vm_metrics;

-- 2. Verify the vm_id Gap (Unknown Placeholder Check)
SELECT
    vm_id,
    COUNT(*) AS row_count
FROM vm_metrics
GROUP BY vm_id
ORDER BY row_count DESC
LIMIT 5;

-- 3. Task Type Resource & Power Analysis
SELECT
    task_type,
    COUNT(*) AS total_rows,
    ROUND(AVG(cpu_usage), 2) AS avg_cpu,
    ROUND(AVG(memory_usage), 2) AS avg_mem,
    ROUND(AVG(power_consumption), 2) AS avg_power,
    ROUND(AVG(energy_efficiency), 3) AS avg_eff
FROM vm_metrics
GROUP BY task_type
ORDER BY avg_power DESC;

-- 4. Task Status & Execution Time Breakdown
SELECT
    task_status,
    COUNT(*) AS total_rows,
    ROUND(AVG(execution_time), 2) AS avg_exec,
    ROUND(AVG(power_consumption), 2) AS avg_power,
    ROUND(AVG(energy_efficiency), 3) AS avg_eff
FROM vm_metrics
GROUP BY task_status
ORDER BY total_rows DESC;

-- 5. Task Priority & Network Traffic Breakdown
SELECT
    task_priority,
    COUNT(*) AS total_rows,
    ROUND(AVG(network_traffic), 2) AS avg_net,
    ROUND(AVG(power_consumption), 2) AS avg_power,
    ROUND(AVG(energy_efficiency), 3) AS avg_eff
FROM vm_metrics
GROUP BY task_priority
ORDER BY total_rows DESC;

-- 6. Numeric Range Check (Outlier & Distribution Sanity Check)
SELECT
    ROUND(MIN(cpu_usage), 2) AS min_cpu,
    ROUND(MAX(cpu_usage), 2) AS max_cpu,
    ROUND(MIN(power_consumption), 2) AS min_pwr,
    ROUND(MAX(power_consumption), 2) AS max_pwr,
    ROUND(MIN(execution_time), 2) AS min_exec,
    ROUND(MAX(execution_time), 2) AS max_exec
FROM vm_metrics;

-- 7. Monthly Workload & Power Trend Analysis
SELECT
    CAST(DATE_TRUNC('month', timestamp) AS DATE) AS month,
    COUNT(*) AS total_rows,
    ROUND(AVG(cpu_usage), 2) AS avg_cpu,
    ROUND(AVG(power_consumption), 2) AS avg_power,
    CAST(SUM(power_consumption) AS BIGINT) AS total_power
FROM vm_metrics
GROUP BY month
ORDER BY month;

-- 8. Missing-Value Flag Audit (*_was_missing columns)
SELECT
    SUM(cpu_usage_was_missing) AS cpu_m,
    SUM(memory_usage_was_missing) AS mem_m,
    SUM(network_traffic_was_missing) AS net_m,
    SUM(power_consumption_was_missing) AS pwr_m,
    SUM(num_executed_instructions_was_missing) AS inst_m,
    SUM(execution_time_was_missing) AS exec_m,
    SUM(energy_efficiency_was_missing) AS eff_m
FROM vm_metrics;