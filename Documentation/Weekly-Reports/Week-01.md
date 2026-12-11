# WEEKLY PROJECT PROGRESS REPORT — WEEK 01

| Project information | Details |
| --- | --- |
| Project Name | FinOpsFlow — Cloud Cost Intelligence & Unit Economics Engine |
| Project Domain | Data Analytics |
| Reporting Period | 10–16 December 2026 (IST) |
| Report Status | Draft |
| Project Phase | Project setup, data preparation and initial validation |
| Prepared By | Rudra Singh |
| Overall Status | In Progress |
| Last Updated | 11 December 2026 (IST) |



## 1. Executive Summary

The team documented the project scope and data inputs, built a Python cleaning notebook, and produced two cleaned datasets. Initial validation confirmed that both exports retained their input row counts and contained no exact duplicate records. The notebook standardized serverless fields and preserved indicators for imputed virtual machine (VM) readings. The datasets are ready for exploratory cost and utilization analysis. Calendar-based serverless spending trends depend on recovering usable dates, and VM time-based analysis must account for incomplete timestamp coverage. Week 2 will focus on confirming data definitions and establishing the first analytical baselines.

### Week 1 Key Metrics

| Metric | Result |
| --- | --- |
| Cleaned serverless dataset | 20,000 rows × 12 columns |
| Cleaned VM dataset | 2,000,000 rows × 19 columns |
| Blank fields in cleaned serverless data | 0 |
| Exact duplicate rows in the cleaned exports | 0 in each dataset |
| VM rows without a usable timestamp | 200,666 (10.03%) |
| VM numeric imputation flags | 7 fields |

## 2. Project Overview

FinOpsFlow addresses the need to explain cloud spending in terms of workload volume, configuration, and service performance. The serverless dataset combines recorded costs with function, runtime, architecture, memory, and execution metrics. The virtual machine (VM) dataset covers resource utilization, power, and task activity. An interactive dashboard is planned to help reviewers identify cost drivers and assess efficiency alongside performance and reliability. The datasets are processed separately because they have no confirmed common key.

## 3. Project Objectives

- Quantify recorded serverless costs and compare spending across functions, runtimes, architectures, and memory allocations. Analyze time trends once timestamp coverage and meaning are established.
- Define a workload unit and test a cost-per-unit metric. A candidate is total recorded USD divided by total invocations within the same group, once the team confirms what each row represents and whether its cost covers the recorded invocations.
- Examine serverless cost and performance trade-offs and VM utilization and energy efficiency. Use the analysis to propose optimization opportunities with explicit performance and reliability checks.
- Present validated metrics and findings in an interactive dashboard, with reproducible calculations and documented limitations.

## 4. Week 1 Objectives

**Inferred from Week 1 deliverables:** Document the project scope, collect and inspect the datasets, and prepare validated exports for exploratory analysis.

## 5. Activities Performed

| Activity | Description | Deliverable | Status |
| --- | --- | --- | --- |
| Project setup | Documented the project scope and dataset inputs, and started the data dictionary. | Project overview, dataset notes and dictionary draft | Completed |
| Data acquisition | Added the raw serverless CSV and documented the raw VM input used by the notebook. | Raw CSV and input notes | In Progress |
| Data preparation | Standardized serverless fields and cleaned the VM input in batches. | Cleaning notebook and two cleaned CSVs | Completed |
| Initial validation | Checked dimensions, missingness, duplicates, selected ranges, and timestamp parseability. | Saved notebook outputs and validated export row counts | In Progress |

## 6. Dataset Understanding and Validation

Dataset publishers, source URLs, and licenses are pending confirmation. The available CSVs were checked directly. Raw VM statistics come from saved notebook outputs because the raw file was unavailable for direct inspection.

| Measure | Serverless Architecture Metrics | VM Cloud Performance Dataset |
| --- | --- | --- |
| Raw → cleaned dimensions | 20,000 × 12 → 20,000 × 12 | 2,000,000 × 12 → 2,000,000 × 19 |
| Important attributes and types | Text request ID, timestamp, function, runtime, architecture and strategy. Integer memory, invocation count and duration. Numeric error rate and USD cost. Mixed cold-start tokens standardized to Boolean. | Text VM ID and task labels, parsed datetime, seven numeric utilization, workload, and energy measures, and seven 0/1 imputation flags. |
| Raw missing values | Runtime 1,000 blanks (5.00%). Strategy 12,375 pandas nulls (61.88%), comprising 1,000 blanks and 11,375 literal `None` entries. | About 10% per field. Includes 200,638 VM IDs and 200,666 timestamps. Numeric fields had 199,038–200,510 missing values each. |
| Cleaned missing values | Zero blank fields. Missing runtime and strategy are represented as `Unknown` and `Not Recorded`. | 200,666 blank timestamps (10.03%). Missing numeric values were imputed and flagged. Missing IDs and task labels are represented as `Unknown`. |
| Duplicate records and keys | Zero exact duplicate rows and zero repeated request IDs in both files. | Raw notebook found zero exact duplicates within batches and zero repeated non-null VM IDs across batches. Cleaned scan found zero duplicate rows and zero repeated IDs after excluding `Unknown`. |

The first 1,000 raw VM records contained 109 missing IDs. The sample duplicate check counted the 108 missing entries after the first as duplicate IDs. The full raw ID check excluded missing IDs.

## 7. Technical Implementation

| Process | Implemented method and purpose |
| --- | --- |
| Serverless cleaning | Copied the raw data and ran `drop_duplicates()`, which removed zero rows. Trimmed category values and labeled missing runtime and strategy fields for grouping. Mapped `TRUE/FALSE/1/0` to Boolean and converted five measures to numeric for aggregation. |
| Serverless quality profiling | Found zero negative values in memory, invocation count, execution duration, or cost and zero error rates above 1. Used a missing-value heatmap and a duration boxplot. Applied the 1.5 × interquartile range (IQR) rule and kept flagged rows for review. |
| VM cleaning and export | Inspected the first 1,000 rows, then processed batches of 100,000 rows to manage memory use. Imputed numeric values with medians from the first 200,000 rows and stored seven indicators for sensitivity checks. Trimmed IDs and task labels and filled missing text with `Unknown`. Left unparseable timestamps blank and appended the processed batches to a single CSV with one header. |
| Export validation | Re-read both CSV exports to reconcile row counts and check for missing values. |

## 8. Tools and Technologies

| Technology | Purpose | Actual usage in the project |
| --- | --- | --- |
| Python, Jupyter Notebook, pandas | Data preparation and validation | Read CSVs, profiled fields, applied transformations, and exported cleaned data with saved validation outputs. |
| Matplotlib and Seaborn | Data quality visualization | Produced the serverless missing-value heatmap and execution-duration boxplot. |
| CSV | Dataset storage and exchange | Stores raw serverless data and both cleaned exports. |

## 9. Key Findings and Business Insights

- **Cold starts.** The cleaned serverless export contains 1,960 cold-start rows (9.80%). Confirm what each row represents before calculating an invocation-level cold-start rate.
- **Execution duration.** The notebook flagged 3,982 serverless records (19.91%) using IQR bounds of −1,334.875 and 2,742.125 ms. Review these records by function and configuration before attributing long durations to inefficiency.
- **Optimization evidence.** Confirm whether the raw `None` entries indicate that no strategy was applied. That distinction affects comparisons between optimization strategies.
- **Time coverage.** VM time analysis can use the 1,799,334 rows with usable timestamps and should report the share of records excluded. Spending drivers, unit cost, and savings remain to be quantified.

## 10. Challenges and Resolutions

| Challenge | Business or Technical Impact | Resolution | Status |
| --- | --- | --- | --- |
| Missing serverless labels and mixed cold-start encodings | Category grouping and Boolean counts could be inconsistent. | Filled labels explicitly and standardized cold-start values. | Completed |
| VM input size and missing numeric readings | Full-file processing can demand more memory. Filled values can influence efficiency estimates. | Cleaned in batches and flagged all numeric imputations. | Completed |
| Incomplete timestamps | Serverless calendar trends are blocked. VM date-based totals have incomplete coverage. | Retained unparseable VM dates as missing. Confirm serverless timestamp meaning and source. | In Progress |
| Notebook uses machine-specific paths and raw VM source details are incomplete | Another reviewer cannot reproduce both exports from the repository alone. | Cleaned exports are available. Portable paths and a documented raw-source retrieval procedure remain pending. | In Progress |

**Potential risks.** Medians from the first 200,000 VM records may distort subgroup comparisons. Confirm how cost and invocation counts relate to avoid double-counting costs or using the wrong denominator.

## 11. Project Progress Tracking

| Workstream | Status | Evidence or next dependency |
| --- | --- | --- |
| Requirement Analysis | In Progress | Broad scope documented. Confirm business questions, grain, KPIs and acceptance criteria. |
| Data Collection | In Progress | Confirm original sources and access to the raw VM file. |
| Data Cleaning | Completed | Both cleaned CSVs are available. |
| Data Validation | In Progress | Initial checks saved. Time coverage, schema, and reproducibility require follow-up. |
| Exploratory Data Analysis | In Progress | Quality profiling complete. Cost and utilization breakdowns pending. |
| Unit Economics Analysis | Planned | Confirm cost and invocation semantics and calculate the baseline. |
| Cost Optimization | Planned | Compare cost, performance, and utilization once baselines are established. |
| Dashboard Development | Planned | Draft a dashboard layout after defining the metrics. |
| Documentation | In Progress | Project notes and the Week 1 report are available. The field-level dictionary is in progress. |
| Final Presentation | Planned | Presentation identified as an internship deliverable. |

## 12. Proposed Plan for Week 2

| Planned activity | Expected deliverable | Priority | Responsible member |
| --- | --- | --- | --- |
| Confirm dataset sources, licenses, what each row represents, and how timestamps are recorded. | Source register and field-level data dictionary | High | To confirm |
| Make notebook paths portable and document validation rules. | Repeatable run instructions and data quality checklist | High | To confirm |
| Compare serverless cost and performance by function, runtime, and architecture. Profile VM utilization and imputation sensitivity separately. | EDA tables and charts with coverage notes | High | To confirm |
| Agree on a workload unit and verify that cost and invocation counts can be combined. | KPI definition and first baseline | High | To confirm |
| Draft a dashboard layout with filters and a data quality view. | Dashboard wireframe tied to confirmed metrics | Medium | To confirm |
| Document decisions, unresolved items, and progress for the mentor. | Week 2 report | High | Rudra Singh |

## 13. Conclusion

As of 11 December 2026, the team has successfully
prepared two cleaned datasets and documented their
data quality limitations. Further validation and
exploratory analysis are planned for the remainder
of Week 1. These activities will establish the
foundation for subsequent cost analysis, unit
economics and dashboard development.

<!--
Week 01 reporting checkpoint
Reporting period: 2026-12-10 to 2026-12-16 (IST)
Reporting cutoff: 2026-12-11 (IST)
Latest reviewed commits:
origin/main: 44deb295f3f6fffe02b90946643f571e766531f5
origin/dataset-cleaning: e319d582daabceb31f9ae7755dbb17a562e5d8f9
origin/Unit-Economics-and-Cost-Optimization: 44deb295f3f6fffe02b90946643f571e766531f5
origin/documentation-report-ppt: 44deb295f3f6fffe02b90946643f571e766531f5
-->
