# WEEK 2 – PROJECT PROGRESS REPORT

**Project Name:** FinOpsFlow – Cloud Cost Intelligence & Unit Economics Engine  
**Organization:** Infotact Solutions  
**Week:** 2  
**Reporting Period:** 17 December 2026 – 23 December 2026

## 1. Executive Summary

Week 2 moved FinOpsFlow from data preparation into exploratory analysis, data-quality validation, SQL-based cost analysis and dashboard planning. The team produced executed Python notebooks for serverless EDA and validation, added four DuckDB SQL scripts, documented initial unit-economics and optimization calculations in Excel workbooks, and expanded the Power BI design documentation. The serverless analysis quantified recorded cost, cold-start impact and architecture-level cost differences. The VM validation confirmed the two-million-row dataset’s dimensions, missing timestamps, placeholder IDs and numeric ranges. Some findings remain exploratory because source definitions, timestamp semantics, workbook assumptions and production dashboard implementation require further validation.

## 2. Project Overview

FinOpsFlow analyzes cloud workload telemetry and recorded serverless costs to support cost intelligence, resource-efficiency analysis and unit-economics decisions. The serverless dataset contains workload, performance and recorded-cost fields. The VM dataset contains utilization, power and energy-efficiency fields but no direct USD cost column. The datasets are analyzed independently, and the current work establishes analytical evidence for a future Power BI reporting layer.

## 3. Project Objectives

- Measure serverless recorded cost by function, runtime, architecture, cold-start status and optimization strategy.
- Relate cost to invocation volume through a cost-per-one-million-invocations metric.
- Validate the cleaned datasets and document missing values, placeholders, ranges and outliers.
- Assess VM resource usage, power consumption and energy efficiency without presenting power as direct cloud billing.
- Prepare repeatable SQL analyses, unit-economics workbooks and dashboard metric definitions.

## 4. Week 2 Objectives

The Week 2 objectives were derived from the Week 1 plan and the deliverables completed during this reporting period. They were to perform serverless EDA, validate the VM and serverless exports, create SQL analysis workflows, begin unit-economics and cost-optimization analysis, and define the Power BI dashboard structure.

## 5. Activities Performed

| Activity | Evidence | Outcome | Status |
| --- | --- | --- | --- |
| Serverless EDA | `Python/FinOpsFlow_Serverless_EDA (1).ipynb` | Cost, architecture, strategy, cold-start, duration, runtime and correlation analyses with saved outputs and charts | Completed |
| Data-quality validation | `Python/FinOpsFlow_Data_Quality_Validation.ipynb`, `Documentation/data_quality_report.md` | Structural, range, duplicate, timestamp, category and outlier checks | Completed |
| VM validation summary | `Dataset/cleaned/vmCloud_validation_summary.csv` on the dataset-cleaning branch | Summary of two-million-row VM validation results | Completed on branch |
| SQL analysis | `SQL/01_data_exploration.sql` through `SQL/04_optimization_analysis.sql` and `SQL/README.md` | Schema, cost, resource, unit-economics and optimization query definitions | Implemented |
| Unit-economics workbooks | Five similarly named Excel workbooks reviewed | Estimated VM resource costs, cost-per-CPU-use, cost-per-instruction and optimization fields | Implemented in workbooks |
| Dashboard planning | `Power bi/README.md` | Three documented Power BI modules with proposed KPIs and DAX measures | Documentation completed; PBIX implementation needed |
| Supporting documentation | `Documentation/data_dictionary.md`, `Documentation/eda_analysis_plan.md` | Field descriptions, quality notes and planned analysis coverage | Updated |

## 6. Dataset Understanding and Validation

| Dataset | Verified findings |
| --- | --- |
| Serverless Architecture Metrics | 20,000 records and 12 columns. The cleaned file has zero missing values and zero duplicate rows. Numeric validation found zero negative values, zero error rates above 1, zero zero-memory values, zero zero-duration values and zero zero-cost values. Runtime values include 1,000 `Unknown` rows and optimization strategy includes 12,375 `Not Recorded` rows. Timestamps are non-missing but contain only truncated time-like values such as `56:14.4`, so calendar trends are not supported. |
| VM Cloud Data | 2,000,000 records and 19 columns after adding seven missing-value indicators. Validation found 200,666 missing timestamps, 200,638 `Unknown` VM IDs and zero duplicate rows. There are 1,799,334 successfully parsed timestamps spanning 1 January 2023 to 20 July 2023, with zero invalid non-missing timestamps. Numeric values passed the documented range checks and no potential IQR outliers were reported in the validation notebook. |

The serverless validation identified **258 records above 5,000 ms** and **five records at the 900,000 ms maximum**. All five maximum-duration records had `cold_start = False`. Three belonged to `AuthHandler`, one to `ReportGen` and one to `ImageProcess`. They were retained pending investigation.

## 7. Technical Implementation

### Python EDA and validation

The serverless EDA notebook loaded the cleaned CSV with pandas, inspected types and descriptive statistics, generated cost and category summaries, calculated correlations, and produced visualizations for function, architecture, strategy, error rate and duration comparisons. Saved outputs confirm successful execution of the reviewed cells. The validation notebook checked business rules, categorical distributions, timestamp format, missing values and high-duration records.

For the VM data, the validation notebook inspected the 19-column cleaned export, checked parsed timestamp coverage, audited all seven missing-value flags, verified category distributions and checked numeric ranges. The notebook reports **1,799,362 unique non-`Unknown` VM IDs** and no duplicate non-null IDs in its validation output.

### SQL analysis

The SQL files define DuckDB queries for schema inspection, row counts, uniqueness, placeholders, missing-value flags, function and runtime cost, architecture comparisons, cold-start impact, task-type and task-status resource metrics, monthly VM trends, and cost per one million invocations. The VM script uses a view to avoid loading the complete CSV into memory. The repository contains query definitions and documentation, but no saved SQL execution logs. SQL results reported below are therefore treated as documented analysis outputs where they are also supported by notebook or README evidence.

### Excel analysis

The workbooks use formulas for CPU, memory, network and energy cost components, estimated cost, cost per CPU usage, resource classification, optimization status, potential saving and optimized cost. The latest-looking `Cost Optimization.xlsx` contains a `Unit Economics` sheet and a `Cost Optimization` sheet with formula-driven columns. The workbook formulas are implemented, but the repository does not provide a methodology note that validates the assumed rates or a consolidated summary of calculated totals. Excel-based results are therefore reported as implemented calculations rather than validated business conclusions.

## 8. Tools and Technologies

| Technology | Actual usage |
| --- | --- |
| Python, pandas, NumPy and Jupyter Notebook | Serverless EDA and dataset validation with saved outputs. |
| Matplotlib and Seaborn | EDA charts for costs, categories, errors and duration. |
| DuckDB SQL | Query definitions for CSV schema, cost, resource and optimization analysis. |
| Microsoft Power BI, Power Query and DAX | Dashboard design documentation and proposed measures. No PBIX file was available. |
| Excel | Formula-based VM unit-economics and cost-optimization workbooks. |
| Git, GitHub and Git LFS | Branch collaboration, pull-request integration and large-file tracking. |

## 9. Key Findings and Business Insights

- Total serverless recorded cost is **$0.1705659549**, with an average of **$0.0000085283 per row**. Function totals are `AuthHandler` $0.068686, `ImageProcess` $0.051282, `DataIngest` $0.033463 and `ReportGen` $0.017135.
- Architecture totals are approximately **$0.127365 for x86_64** and **$0.043201 for arm64**. The SQL documentation reports arm64 cost per one million invocations approximately **16.6%–21.0% lower** across the four functions. The estimated **$0.026 or 15.1%** reduction is an opportunity estimate, not a production savings commitment.
- Cold-start rows total **1,960**. Their mean duration is **2,117.2 ms**, compared with **1,370.4 ms** for warm rows. Their recorded cost per 1,000 rows is documented as approximately **4.2 times higher**.
- Memory and duration warrant further investigation. The notebook reports a weak memory-to-cost correlation of **0.135094**, duration-to-cost correlation of **0.007619**, and invocation-to-cost correlation of **−0.010036**. These correlations do not establish causation.
- VM analysis has no direct USD cost field. Documented averages are approximately CPU 50, power 250.1 and energy efficiency 0.5, with broadly flat category and monthly distributions. This should be treated as exploratory because the distribution appears highly uniform.

## 10. Challenges and Resolutions

| Challenge | Impact | Resolution or next action | Status |
| --- | --- | --- | --- |
| Truncated serverless timestamps | Calendar-based spending trends cannot be established. | Retained the field and documented the limitation. Confirm the source format before time-series reporting. | Open |
| Missing VM timestamps and placeholder IDs | VM time trends and VM-level rankings can be biased. | Report missingness and filter placeholders in future queries. | Managed; further analysis pending |
| Large VM CSV | Full-file analysis requires memory-aware processing. | Used batch cleaning previously and a DuckDB view for SQL analysis. | Addressed |
| Local paths in SQL and notebooks | Other users cannot execute the workflows without path changes. | Document path updates as a reproducibility task. | Open |
| Excel assumptions lack a consolidated methodology | Estimated savings cannot yet be treated as validated financial results. | Review rates, formulas and summary outputs with the team. | Open |
| No PBIX file in the repository | Dashboard implementation cannot be independently verified. | Treat Power BI README content as design documentation until the PBIX and screenshots are formally linked. | Open |

## 11. Project Progress Tracking

| Workstream | Status | Evidence |
| --- | --- | --- |
| Requirement Analysis | In Progress | EDA plan and dashboard modules documented. |
| Data Collection | In Progress | Source and timestamp definitions remain open. |
| Data Cleaning | Completed | Cleaned serverless and VM exports available. |
| Data Validation | Completed for current checks | Python validation notebook and VM summary available, with follow-up interpretation required. |
| Exploratory Data Analysis | In Progress | Serverless EDA executed. VM analytical interpretation remains limited by synthetic-looking distributions. |
| Unit Economics Analysis | In Progress | Cost-per-million-invocations SQL and Excel calculations implemented. Assumptions require review. |
| Cost Optimization | In Progress | Architecture and cold-start opportunities identified. |
| Dashboard Development | In Progress | Power BI modules, KPIs and DAX examples documented. PBIX file unavailable. |
| Documentation | In Progress | Data dictionary, EDA plan, data-quality report and this report updated. |
| Final Presentation | Planned | Requires confirmed KPIs and dashboard outputs. |

## 12. Conclusion

Week 2 delivered the first analytical layer of FinOpsFlow. The team completed executed serverless EDA and validation, documented VM quality results, built SQL workflows, implemented workbook-based unit-economics calculations and defined Power BI dashboard modules. The main next steps are to validate workbook assumptions, resolve timestamp and source limitations, verify SQL outputs through reproducible execution, and connect confirmed KPIs to the final dashboard.

<!-- Audit checkpoint: fetched 23 December 2026. Remote refs reviewed: origin/main 6339802, origin/dataset-cleaning 489a24b, origin/SQL-queries 0a6db9f, origin/Unit-Economics-and-Cost-Optimization f20475c, origin/power-bi-dashboards 0582cce, origin/documentation-report-ppt 81b7024, origin/subhodevsahu002-maker-patch-1 61b37fc. GitHub displayed 66 commits on main; the local audit found 70 reachable commits across refs and 28 commits dated 17–23 December across all refs. -->
