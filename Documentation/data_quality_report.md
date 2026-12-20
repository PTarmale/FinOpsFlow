# FinOpsFlow – Serverless Dataset Quality Validation

## 1. Dataset Overview
- Total records: 20,000
- Total columns: 12
- Missing values: 0
- Duplicate rows: 0

## 2. Data Type Validation
Checked numerical, categorical, Boolean and object data types. The detected data types were appropriate for the current analysis.

## 3. Numerical Range Validation
- Negative numerical values: 0
- Error rates above 1: 0
- Zero memory values: 0
- Zero execution duration values: 0
- Zero cost values: 0

## 4. Outlier Investigation
- Records with execution duration above 5,000 ms: 258
- Maximum execution duration: 900,000 ms
- Records with maximum duration: 5

All five maximum-duration records had cold_start = False. Three belonged to AuthHandler, one to ReportGen and one to ImageProcess.

## 5. Data Quality Decision
The five maximum-duration records and all other high-duration records were retained. Further investigation is recommended because their cause is not confirmed.

## 6. Conclusion
The cleaned Serverless dataset passed the initial structural, missing-value, duplicate and numerical range checks. Unusually high execution durations were identified and documented for further investigation.
