# FinOpsFlow – Data Cleaning Methodology

## 1. Introduction

This document describes the data cleaning procedures performed on the Serverless Architecture Metrics and VM Cloud datasets for the FinOpsFlow project.

The objective was to improve data consistency, handle missing values, standardize data types, validate data quality and prepare reliable datasets for Exploratory Data Analysis (EDA).

## 2. Serverless Architecture Metrics Dataset

**Original dataset size:** 20,000 rows × 12 columns.

### Cleaning activities

1. Checked missing values across all columns.
2. Identified 1,000 missing values in `runtime_environment` (5%).
3. Identified 12,375 missing values in `optimization_strategy` (61.88%).
4. Standardized inconsistent Boolean representations in `cold_start`.
5. Checked numerical columns for invalid and negative values.
6. Preserved missing categorical information using `Unknown` and `Not Recorded` labels.
7. Retained original timestamp strings because they did not provide a consistently interpretable date format.
8. Checked duplicate records and data types.

### Validation results

- Total records: 20,000.
- Total columns: 12.
- Missing values after cleaning: 0.
- Duplicate rows: 0.
- Invalid cold-start values: 0.
- Negative numerical values: 0.

### Output

The cleaned Serverless dataset contains 20,000 rows and 12 columns.

## 3. VM Cloud Dataset

**Original dataset size:** 2,000,000 rows × 12 columns.

### Cleaning activities

1. Processed the dataset in chunks to manage memory usage.
2. Identified missing values across numerical, categorical, identifier and timestamp columns.
3. Used estimated numerical medians calculated from the first 200,000 rows to fill missing numerical values.
4. Added seven missing-value indicator columns to preserve information about originally missing numerical values.
5. Replaced missing categorical values and VM identifiers with `Unknown`.
6. Converted timestamps using Pandas datetime parsing with invalid values coerced to missing.
7. Preserved missing timestamps instead of inventing dates.
8. Checked numerical ranges and categorical consistency.

### Validation results

- Total records: 2,000,000.
- Total columns after cleaning: 19.
- Duplicate rows: 0.
- Missing timestamps: 200,666.
- Successfully parsed timestamps: 1,799,334.
- Invalid non-missing timestamps: 0.
- Unknown VM IDs: 200,638.
- Negative numerical values: 0.
- Invalid missing-value indicator entries: 0.

**Note:** Repeated `Unknown` VM IDs represent missing identifiers replaced with a placeholder. They do not establish duplicate real VM records.

### Output

The cleaned VM Cloud dataset contains 2,000,000 rows and 19 columns, including seven missing-value indicator columns.

## 4. Data Quality Considerations

- Missing timestamps were retained rather than fabricated.
- Unknown identifiers and categorical values were retained as placeholders.
- Numerical imputation used estimated medians from a sample of the VM dataset, not exact full-dataset medians.
- Missing-value indicator columns preserve information about originally missing numerical values.
- Potential extreme values were investigated rather than automatically deleted.
- The Serverless dataset does not document the precise aggregation grain of `total_cost_usd`; therefore, cost metrics are treated as recorded dataset values rather than verified invoice-level or per-request costs.
- The two datasets were analyzed separately because a verified common identifier was not established.

## 5. Tools and Technologies

- Python
- Pandas
- NumPy
- Jupyter Notebook
- Git and GitHub

## 6. Conclusion

The cleaning process prepared both datasets for further analysis and dashboard development. Data quality validation, missing-value indicators and documentation help maintain transparency about the transformations applied.

The cleaned datasets should be interpreted with the documented limitations, particularly regarding estimated VM medians, missing timestamps, placeholder identifiers and undocumented Serverless cost aggregation details.