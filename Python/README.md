# Python – Data Cleaning

This folder contains the Python notebook and supporting files used for data cleaning in the **FinOpsFlow – Cloud Cost Intelligence & Unit Economics Engine** project.

## Project Responsibilities

- Dataset inspection and exploration
- Missing-value analysis
- Duplicate-value checking
- Data type correction
- Handling missing values
- Categorical data standardization
- Data validation
- Exporting cleaned datasets

## Datasets

### 1. Serverless Architecture Metrics
File: `serverless_architecture_metrics_cleaned.csv`

Contains information about:
- Function names
- Runtime environments
- Architectures
- Memory allocation
- Invocations
- Cold starts
- Error rates
- Execution duration
- Recorded cost in USD

### 2. VM Cloud Data
File: `vmCloud_data_cleaned.csv`

Contains information about:
- VM identifiers
- Timestamps
- CPU and memory usage
- Network traffic
- Power consumption
- Execution time
- Energy efficiency
- Task information

## Tools and Libraries

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook

## Notebook

`FinOpsFlow_Data_Cleaning.ipynb`

This notebook documents the data inspection, cleaning, validation, and export process for both datasets.

## Notes

- Original datasets are kept unchanged.
- Missing values in numeric columns of the VM dataset were filled using sample-based medians.
- Missing timestamps are retained as missing rather than replaced with invented dates.
- The two datasets are analyzed separately because they do not have a confirmed common key.
- The large VM dataset may be stored outside GitHub. Refer to the project dataset documentation for its original source and access instructions.

## Project

**FinOpsFlow – Cloud Cost Intelligence & Unit Economics Engine**

