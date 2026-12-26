\# FinOpsFlow – KPI Definitions



\## 1. Introduction



This document defines the key performance indicators (KPIs) identified from the Serverless Architecture Metrics and VM Cloud datasets.



These KPIs are intended to support the FinOpsFlow dashboard by presenting recorded costs, execution performance, resource utilization, and data quality metrics.



\## 2. Serverless Architecture Metrics KPIs



| KPI | Definition | Calculation |

|---|---|---|

| Total Recorded Cost | Sum of recorded cost values | SUM(total\_cost\_usd) |

| Average Recorded Cost | Average recorded cost per dataset row | AVERAGE(total\_cost\_usd) |

| Total Invocations | Total recorded invocations | SUM(invocations\_count) |

| Average Execution Duration | Average execution duration in milliseconds | AVERAGE(execution\_duration\_ms) |

| Median Execution Duration | Middle execution duration value | MEDIAN(execution\_duration\_ms) |

| Average Error Rate | Average recorded error rate expressed as a percentage | AVERAGE(error\_rate) × 100 |

| Cold Start Count | Number of records with cold\_start = TRUE | COUNT of TRUE records |

| Cold Start Rate | Percentage of records with cold starts | TRUE records / Total records × 100 |

| Cost by Function | Recorded cost grouped by function | SUM(total\_cost\_usd) by function\_name |

| Cost by Architecture | Recorded cost grouped by architecture | SUM(total\_cost\_usd) by architecture |

| Cost by Runtime | Recorded cost grouped by runtime environment | SUM(total\_cost\_usd) by runtime\_environment |

| Cost by Optimization Strategy | Recorded cost grouped by optimization strategy | SUM(total\_cost\_usd) by optimization\_strategy |



\## 3. VM Cloud Dataset KPIs



| KPI | Definition | Calculation |

|---|---|---|

| Average CPU Usage | Average CPU utilization | AVERAGE(cpu\_usage) |

| Average Memory Usage | Average memory utilization | AVERAGE(memory\_usage) |

| Average Network Traffic | Average recorded network traffic | AVERAGE(network\_traffic) |

| Average Power Consumption | Average recorded power consumption | AVERAGE(power\_consumption) |

| Average Execution Time | Average recorded execution time | AVERAGE(execution\_time) |

| Average Energy Efficiency | Average recorded energy efficiency | AVERAGE(energy\_efficiency) |

| Total Executed Instructions | Sum of recorded executed instructions | SUM(num\_executed\_instructions) |

| Task Distribution | Number of records by task type | COUNT grouped by task\_type |

| Task Priority Distribution | Number of records by priority | COUNT grouped by task\_priority |

| Task Status Distribution | Number of records by status | COUNT grouped by task\_status |

| Missing Timestamp Count | Number of records without timestamps | COUNT of missing timestamps |

| Unknown VM ID Count | Number of records with Unknown VM IDs | COUNT where vm\_id = Unknown |



\## 4. Data Quality KPIs



| KPI | Definition | Calculation |

|---|---|---|

| Total Records | Total number of dataset records | COUNTROWS(dataset) |

| Duplicate Records | Number of complete duplicate rows | Count of duplicated rows |

| Missing Timestamp Percentage | Percentage of records without timestamps | Missing timestamps / Total records × 100 |

| Unknown Identifier Percentage | Percentage of records with Unknown VM IDs | Unknown VM IDs / Total records × 100 |

| Missing Data Imputation Count | Number of values originally missing before imputation | SUM of the relevant missing-value indicator |



\## 5. Recommended Dashboard Sections



\### Serverless Overview

\- Total recorded cost

\- Average recorded cost

\- Total invocations

\- Average execution duration

\- Average error rate



\### Serverless Cost Analysis

\- Recorded cost by function

\- Recorded cost by architecture

\- Recorded cost by runtime

\- Recorded cost by optimization strategy



\### Serverless Performance

\- Execution duration by memory configuration

\- Error rate by function

\- Cold-start count and rate



\### VM Cloud Resource Utilization

\- Average CPU usage

\- Average memory usage

\- Network traffic

\- Power consumption

\- Energy efficiency

\- Task distribution



\### Data Quality Overview

\- Total records

\- Missing timestamps

\- Unknown VM identifiers

\- Original missing-value counts



\## 6. Important Calculation Notes



1\. Serverless cost values should be described as recorded dataset costs, not verified invoice amounts.

2\. Average recorded cost per row should not automatically be interpreted as cost per invocation.

3\. Error rate should be displayed as a percentage.

4\. Execution duration should be displayed in milliseconds unless a conversion is explicitly applied.

5\. VM numerical missing values were imputed using sample-based medians. Missing-value indicators should be used when reporting original missingness.

6\. Missing timestamps should not be replaced with fabricated dates.

7\. Unknown VM identifiers and task categories represent missing information.

8\. The Serverless and VM Cloud datasets should be analyzed separately because no confirmed common key is available.



\## 7. Conclusion



These KPI definitions provide a consistent foundation for the FinOpsFlow dashboard.



The dashboard team should confirm the metric definitions, aggregation levels, and units before implementation to ensure accurate interpretation of the results.

