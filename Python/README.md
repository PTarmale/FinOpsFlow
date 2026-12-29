# Python – Data Cleaning, Validation & EDA

This folder contains the Python notebooks used for data cleaning, data quality validation, and exploratory data analysis for the **FinOpsFlow – Cloud Cost Intelligence & Unit Economics Engine** project.

## Project Responsibilities

- Dataset inspection and exploration
- Missing-value analysis and treatment
- Duplicate record validation
- Data type correction
- Categorical data standardization
- Data quality checks
- Exploratory data analysis (EDA)
- Exporting cleaned datasets and validation summaries

## Datasets

### 1. Serverless Architecture Metrics

File: `serverless_architecture_metrics_cleaned.csv`

Contains:
- Function names and runtime environments
- Architecture and memory allocation
- Invocation counts and cold starts
- Error rates and execution duration
- Recorded cost in USD

### 2. VM Cloud Data

File: `vmCloud_data_cleaned.csv`

Contains:
- VM identifiers and timestamps
- CPU and memory usage
- Network traffic and power consumption
- Executed instructions and execution time
- Energy efficiency
- Task type, priority, and status

## Jupyter Notebooks

| Notebook | Purpose |
|---|---|
| `FinOpsFlow_Data_Cleaning.ipynb` | Data inspection, cleaning, missing-value treatment, and cleaned dataset export for both datasets. |
| `FinOpsFlow_Data_Quality_Validation.ipynb` | Data quality validation for both Serverless and VM datasets, including missing values, duplicates, data types, and value ranges. |
| `FinOpsFlow_Serverless_EDA (1).ipynb` | Exploratory analysis of Serverless cost and performance metrics. |

## Tools and Libraries

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook

## Data Cleaning Notes

- Original datasets are kept unchanged.
- Missing numeric values in the VM dataset were filled using sample-based medians.
- Missing timestamps are retained as missing rather than replaced with invented dates.
- Missing-value indicator columns are retained in the cleaned VM dataset.
- The two datasets are analyzed separately because they do not have a confirmed common key.
- Recorded cost values are analyzed as provided by the Serverless dataset; they should not automatically be interpreted as complete cloud billing or invoice totals.

## Large Dataset Storage

The cleaned VM dataset is large and is tracked using **Git Large File Storage (Git LFS)**.

To retrieve large files after cloning the repository:

```bash
git lfs install
git lfs pull
```

Ensure Git LFS is installed before downloading the large dataset.

## Project

**FinOpsFlow – Cloud Cost Intelligence & Unit Economics Engine**