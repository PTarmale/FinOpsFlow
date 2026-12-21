-- =====================================================================
-- FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine
-- File: 02_serverless_cost_analysis.sql
-- Author: Member 3 (SQL Analysis)
-- Dataset: serverless_architecture_metrics_cleaned.csv (20,000 rows)
-- Note: Update the CSV path below if running on a different computer.
-- =====================================================================

-- 0. Load Cleaned CSV into a DuckDB Table
CREATE OR REPLACE TABLE serverless_metrics AS
SELECT *
FROM read_csv_auto('C:\Users\Pc\OneDrive\Documents\FinOpsFlow\serverless_architecture_metrics_cleaned.csv');

-- Inspect column names and data types
DESCRIBE serverless_metrics;

-- 1. Dataset Overview & Duplicate Check
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT request_id) AS unique_requests,
    COUNT(DISTINCT function_name) AS unique_functions,
    SUM(invocations_count) AS total_invocations,
    ROUND(SUM(total_cost_usd), 4) AS total_cost_usd
FROM serverless_metrics;

-- 2. Function-Wise Cost Analysis
SELECT
    function_name,
    COUNT(*) AS total_rows,
    SUM(invocations_count) AS total_invocations,
    ROUND(SUM(total_cost_usd), 4) AS total_cost_usd
FROM serverless_metrics
GROUP BY function_name
ORDER BY total_cost_usd DESC;

-- 3. Runtime-Wise Cost, Speed & Error Analysis
SELECT
    runtime_environment,
    COUNT(*) AS total_rows,
    ROUND(SUM(total_cost_usd), 4) AS total_cost_usd,
    ROUND(AVG(execution_duration_ms), 1) AS avg_duration_ms,
    ROUND(AVG(error_rate) * 100, 2) AS avg_error_pct
FROM serverless_metrics
GROUP BY runtime_environment
ORDER BY total_cost_usd DESC;

-- 4. Architecture-Wise Comparison (x86_64 vs arm64)
SELECT
    architecture,
    COUNT(*) AS total_rows,
    ROUND(SUM(total_cost_usd), 4) AS total_cost_usd,
    ROUND(AVG(execution_duration_ms), 1) AS avg_duration_ms,
    ROUND(AVG(memory_mb), 1) AS avg_memory_mb
FROM serverless_metrics
GROUP BY architecture
ORDER BY total_cost_usd DESC;

-- 5. Cold Start Impact Analysis
SELECT
    cold_start,
    COUNT(*) AS total_rows,
    ROUND(AVG(execution_duration_ms), 1) AS avg_duration_ms,
    ROUND(AVG(error_rate) * 100, 2) AS avg_error_pct,
    ROUND(AVG(total_cost_usd) * 1000, 4) AS cost_per_1k_rows
FROM serverless_metrics
GROUP BY cold_start
ORDER BY cold_start DESC;

-- 6. Optimization Strategy Comparison
SELECT
    optimization_strategy,
    COUNT(*) AS total_rows,
    ROUND(AVG(CASE WHEN cold_start = true THEN 100.0 ELSE 0.0 END), 2) AS cold_pct,
    ROUND(AVG(execution_duration_ms), 1) AS avg_ms,
    ROUND(AVG(total_cost_usd) * 1000, 4) AS cost_1k
FROM serverless_metrics
GROUP BY optimization_strategy
ORDER BY cost_1k DESC;

-- 7. Data Quality & Range Check
SELECT
    MIN(LENGTH(timestamp)) AS min_ts_len,
    MAX(LENGTH(timestamp)) AS max_ts_len,
    MIN(memory_mb) AS min_mem,
    MAX(memory_mb) AS max_mem,
    MAX(execution_duration_ms) AS max_ms
FROM serverless_metrics;