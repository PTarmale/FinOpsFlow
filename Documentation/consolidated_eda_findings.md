# FinOpsFlow – Consolidated EDA Findings

## 1. Introduction

This document summarizes the Exploratory Data Analysis (EDA) performed on the Serverless Architecture Metrics and VM Cloud datasets for the FinOpsFlow project.

The objective is to understand recorded cloud costs, execution performance, resource utilization, and data quality.

## 2. Serverless Architecture Metrics Dataset

**Dataset size:** 20,000 records and 12 columns.

### Cost Analysis

- Total recorded cost: approximately $0.170566.
- AuthHandler recorded the highest aggregate cost: $0.068686.
- ImageProcess recorded cost: $0.051282.
- DataIngest recorded cost: $0.033463.
- ReportGen recorded cost: $0.017135.
- x86_64 recorded higher aggregate cost than arm64.

### Performance Analysis

- ImageProcess had the highest average error rate (approximately 9.25%).
- Average execution duration was highest for the 128 MB memory configuration.
- Average execution duration was lowest for the 2048 MB memory configuration.
- Cold-start records showed higher average execution duration than non-cold-start records.

### Cost Relationships

- Execution duration and recorded cost showed a very weak positive correlation (0.007619).
- Memory allocation and recorded cost showed a weak positive correlation (0.135094).
- Invocation count and recorded cost showed a very weak negative correlation (-0.010036).

## 3. VM Cloud Dataset

**Dataset size:** 2,000,000 records and 19 columns after cleaning.

The dataset contains information about CPU usage, memory usage, network traffic, power consumption, execution time, energy efficiency, and task information.

### Data Quality Findings

- No complete duplicate records were found.
- 200,666 missing timestamps were retained.
- 200,638 VM identifiers were represented as Unknown.
- No negative numerical values were identified.
- No invalid non-missing timestamps were identified.
- Missing-value indicators were validated.
- No potential IQR outliers were detected in the seven numerical columns.

### Resource Utilization

CPU usage and memory usage were within the observed range of 0–100.

Further resource utilization analysis can examine CPU, memory, network traffic, power consumption, and energy efficiency across task categories and priorities.

## 4. Important Data Limitations

- The Serverless dataset does not provide complete invoice-level billing information.
- The meaning and aggregation grain of recorded cost values should be confirmed before interpreting them as per-request or invoice costs.
- The Serverless timestamp field does not contain consistently interpretable calendar timestamps.
- The two datasets do not have a confirmed common key and were analyzed separately.
- VM missing numerical values were imputed using sample-based medians, with missing-value indicators retained.

## 5. Conclusion

The EDA identified differences in recorded costs, execution performance, error rates, and resource utilization.

The validation activities improved confidence in the cleaned datasets and documented remaining data limitations.

These findings can support KPI selection, further analysis, and preparation of the FinOpsFlow dashboard.
