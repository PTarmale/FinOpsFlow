\# FinOpsFlow – Cleaned Dataset Handoff



\## 1. Purpose



This document provides the cleaned datasets, validation information, key analytical findings and interpretation guidelines for the FinOpsFlow dashboard and reporting work.



The datasets are provided separately because no verified common identifier has been established between them.



\## 2. Serverless Architecture Metrics Dataset



\*\*File:\*\* `serverless\_architecture\_metrics\_cleaned.csv`



\*\*Location:\*\* `Dataset/cleaned/`



\*\*Dataset size:\*\* 20,000 rows × 12 columns.



\### Important columns



\- `function\_name`: Serverless function name.

\- `runtime\_environment`: Runtime technology.

\- `architecture`: CPU architecture.

\- `memory\_mb`: Configured memory.

\- `cold\_start`: Cold-start indicator.

\- `invocations\_count`: Recorded invocation count.

\- `optimization\_strategy`: Optimization strategy.

\- `error\_rate`: Recorded error rate.

\- `execution\_duration\_ms`: Execution duration.

\- `total\_cost\_usd`: Recorded cost value.



\### Key findings



\- Total recorded cost: approximately $0.170566.

\- AuthHandler has the highest recorded aggregate cost among the functions.

\- x86\_64 has higher aggregate recorded cost than arm64.

\- Cold-start records have a higher average recorded cost per row than non-cold-start records.

\- ImageProcess has the highest average error rate among the four functions.



\## 3. VM Cloud Dataset



\*\*File:\*\* `vmCloud\_data\_cleaned.csv`



\*\*Location:\*\* `Dataset/cleaned/`



\*\*Dataset size:\*\* 2,000,000 rows × 19 columns.



\### Important columns



\- `vm\_id`: Virtual machine identifier.

\- `timestamp`: Parsed timestamp.

\- `cpu\_usage`: CPU utilization.

\- `memory\_usage`: Memory utilization.

\- `network\_traffic`: Network traffic measurement.

\- `power\_consumption`: Power consumption measurement.

\- `num\_executed\_instructions`: Executed instructions.

\- `execution\_time`: Execution time.

\- `energy\_efficiency`: Energy efficiency measurement.

\- `task\_type`: Task category.

\- `task\_priority`: Task priority.

\- `task\_status`: Task status.



The seven additional columns ending in `\_was\_missing` indicate whether the corresponding numerical value was originally missing.



\## 4. Validation Summary Files



\- `serverless\_validation\_summary.csv`

\- `vmCloud\_validation\_summary.csv`



These files contain data quality validation results for the respective datasets.



The Serverless dataset has 20,000 records and no remaining missing values after cleaning.



The VM dataset has 2,000,000 records, including 200,666 missing timestamps retained as missing values. Its numerical missing values were imputed using estimated medians from the first 200,000 rows, with missing-value indicator columns retained.



\## 5. Recommended Dashboard KPIs



\### Serverless dashboard



\- Total recorded cost (USD).

\- Average recorded cost per dataset row.

\- Total invocations.

\- Average execution duration.

\- Average error rate.

\- Cold-start count and rate.

\- Recorded cost by function.

\- Recorded cost by architecture.

\- Recorded cost by runtime environment.



\### VM Cloud dashboard



\- Average CPU usage.

\- Average memory usage.

\- Average network traffic.

\- Average power consumption.

\- Average execution time.

\- Average energy efficiency.

\- Total executed instructions.

\- Task distribution by type, priority and status.



\### Data quality dashboard



\- Total records.

\- Duplicate row count.

\- Missing timestamp count.

\- Unknown VM ID count.

\- Original missing numerical values, using the indicator columns.



\## 6. Important Interpretation Guidelines



1\. Treat Serverless `total\_cost\_usd` as recorded dataset cost. Its aggregation grain is undocumented, so do not label it as verified invoice-level or per-request cost.

2\. The VM numerical medians were estimated using the first 200,000 rows, not the entire dataset.

3\. Missing timestamps have not been fabricated.

4\. Repeated `Unknown` VM IDs represent missing identifiers, not repeated known VM identities.

5\. Use the `\_was\_missing` columns when investigating originally missing numerical values.

6\. Do not combine the Serverless and VM datasets without a verified relationship.

7\. Always display measurement units and clearly explain the meaning of each KPI.



\## 7. Handoff



The cleaned datasets, validation summaries, EDA findings, KPI definitions and cleaning methodology are provided in the project repository.



The dashboard development team should use these resources when building and interpreting the FinOpsFlow dashboard.

