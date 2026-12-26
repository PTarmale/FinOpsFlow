\# FinOpsFlow – Data Cleaning Methodology



\## 1. Introduction



This document describes the data cleaning procedures performed on the Serverless Architecture Metrics and VM Cloud datasets for the FinOpsFlow project.



The objective was to improve data consistency, handle missing values, standardize data types and prepare reliable datasets for Exploratory Data Analysis (EDA).



\## 2. Serverless Architecture Metrics Dataset



\*\*Original dataset size:\*\* 20,000 rows × 12 columns.



\### Cleaning activities



1\. Checked missing values in all columns.

2\. Identified 1,000 missing values in `runtime\_environment`.

3\. Identified 12,375 missing values in `optimization\_strategy`.

4\. Standardized the `cold\_start` column by converting inconsistent Boolean representations into Boolean values.

5\. Checked numerical columns for invalid and negative values.

6\. Preserved missing categorical information using the `Unknown` and `Not Recorded` labels.

7\. Retained the original timestamp strings because they did not provide a consistently interpretable date format.

8\. Checked duplicate records and data types.



\### Output



The cleaned dataset contains 20,000 rows and 12 columns.



\## 3. VM Cloud Dataset



\*\*Original dataset size:\*\* 2,000,000 rows × 12 columns.



\### Cleaning activities



1\. Processed the dataset in chunks to manage memory usage.

2\. Identified missing values across numerical, categorical, identifier and timestamp columns.

3\. Used estimated numerical medians calculated from the first 200,000 rows to fill missing numerical values.

4\. Added seven missing-value indicator columns to preserve information about originally missing numerical values.

5\. Replaced missing categorical values and VM identifiers with `Unknown`.

6\. Converted timestamps using Pandas datetime parsing with invalid values coerced to missing.

7\. Preserved missing timestamps instead of inventing dates.

8\. Checked numerical ranges and categorical consistency.



\### Output



The cleaned dataset contains 2,000,000 rows and 19 columns, including seven missing-value indicator columns.



\## 4. Data Quality Considerations



\- No complete duplicate rows were identified in the validation checks.

\- Missing timestamps were retained rather than fabricated.

\- Unknown identifiers were retained as placeholders.

\- Numerical imputation used estimated medians from a sample of the VM dataset, not exact full-dataset medians.

\- Potential extreme values were investigated rather than automatically deleted.



\## 5. Tools and Technologies



\- Python

\- Pandas

\- NumPy

\- Jupyter Notebook

\- Git and GitHub



\## 6. Conclusion



The cleaning process prepared both datasets for further analysis and dashboard development. Missing-value indicators and validation summaries help maintain transparency about the transformations applied.



The cleaned datasets should be interpreted with the documented limitations, particularly regarding estimated VM medians, missing timestamps and undocumented Serverless cost aggregation grain.

