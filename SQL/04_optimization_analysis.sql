-- =====================================================================
-- FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine
-- File: 04_optimization_analysis.sql
-- Author: Member 3 (SQL Analysis)
-- Purpose: Unit economics, architecture migration opportunity (x86_64
--          to arm64), cold start impact, optimization strategies, and
--          execution duration / timeout bucket analysis.
-- Note: Update the CSV path below if running on a different computer.
-- =====================================================================

-- 1. Function x Architecture Unit Economics (Cost per 1M Invocations)
SELECT
    function_name,
    architecture,
    COUNT(*) AS total_rows,
    ROUND(AVG(CASE WHEN cold_start = true THEN 100.0 ELSE 0.0 END), 2) AS cold_pct,
    ROUND(SUM(total_cost_usd) * 1000000.0 / SUM(invocations_count), 4) AS cost_1m_inv,
    ROUND(SUM(total_cost_usd), 4) AS cost_usd
FROM read_csv_auto('E:\FinOpsFlow\serverless_architecture_metrics_cleaned.csv')
GROUP BY function_name, architecture
ORDER BY cost_usd DESC;

-- 2. Execution Duration & 15-Minute Timeout Buckets
SELECT
    CASE
        WHEN execution_duration_ms >= 900000 THEN '4_15min_max'
        WHEN execution_duration_ms >= 60000 THEN '3_1_to_15min'
        WHEN execution_duration_ms >= 1000 THEN '2_1s_to_1min'
        ELSE '1_under_1s'
    END AS duration_bucket,
    COUNT(*) AS total_rows,
    ROUND(AVG(CASE WHEN cold_start = true THEN 100.0 ELSE 0.0 END), 2) AS cold_pct,
    ROUND(AVG(memory_mb), 0) AS avg_mem_mb,
    ROUND(SUM(total_cost_usd), 4) AS cost_usd
FROM read_csv_auto('E:\FinOpsFlow\serverless_architecture_metrics_cleaned.csv')
GROUP BY duration_bucket
ORDER BY duration_bucket;

-- 3. Cold Start Cost & Duration Impact
SELECT
    cold_start,
    COUNT(*) AS total_rows,
    ROUND(AVG(execution_duration_ms), 1) AS avg_duration_ms,
    ROUND(AVG(error_rate) * 100, 2) AS avg_error_pct,
    ROUND(AVG(total_cost_usd) * 1000, 4) AS cost_per_1k_rows
FROM read_csv_auto('E:\FinOpsFlow\serverless_architecture_metrics_cleaned.csv')
GROUP BY cold_start
ORDER BY cold_start DESC;

-- 4. Optimization Strategy Comparison
SELECT
    optimization_strategy,
    COUNT(*) AS total_rows,
    ROUND(AVG(CASE WHEN cold_start = true THEN 100.0 ELSE 0.0 END), 2) AS cold_pct,
    ROUND(AVG(execution_duration_ms), 1) AS avg_ms,
    ROUND(AVG(total_cost_usd) * 1000, 4) AS cost_1k
FROM read_csv_auto('E:\FinOpsFlow\serverless_architecture_metrics_cleaned.csv')
GROUP BY optimization_strategy
ORDER BY cost_1k DESC;