
## Dataset Cleaning Summary

### 1. Serverless Architecture Metrics
- Original records: 20,000
- Original columns: 12
- Duplicate records: Checked and removed during cleaning.
- Missing runtime environments: Replaced with `Unknown`.
- Missing optimization strategies: Replaced with `Not Recorded`.
- Cold-start values standardized into Boolean values.
- Numeric columns converted to appropriate numeric data types.

### 2. VM Cloud Dataset
- Original records: 2,000,000
- Original columns: 12
- Duplicate records: 0
- Duplicate non-null VM IDs: 0
- Missing numeric values: Imputed using sample-based medians.
- Missing categorical values: Replaced with `Unknown`.
- Missing timestamps: Retained as missing.
- Added missing-value indicator columns for numeric fields.

### Tools Used
- Python
- Pandas
- NumPy
- Jupyter Notebook
- GitHub and Git LFS
