# WEEK 3 – PROJECT PROGRESS REPORT

**Project Name:** FinOpsFlow – Cloud Cost Intelligence & Unit Economics Engine  
**Organization:** Infotact Solutions  
**Role:** Data Associate L1 Intern – Data Analytics  
**Week:** 3  
**Reporting Period:** 24 December 2026 – 30 December 2026

## 1. Executive Summary

During Week 3, I focused on improving the reliability, documentation and handoff of the cleaned datasets used in FinOpsFlow. I worked on VM dataset validation documentation, updated the data-cleaning methodology, prepared a dataset handoff document and improved the Python documentation.

## 2. Project Overview

FinOpsFlow is a group project focused on analyzing cloud workload metrics, recorded serverless costs and resource efficiency. My contribution focuses on Python-based data preparation, cleaning, validation, EDA documentation and GitHub documentation.

## 3. Project Objectives

- Maintain reliable cleaned datasets.
- Validate data quality and document validation results.
- Explain data-cleaning methods and assumptions.
- Prepare clear documentation for team members.
- Maintain organized GitHub contributions.

## 4. Week 3 Objectives

- Complete VM dataset validation documentation.
- Improve the data-cleaning methodology.
- Prepare a consolidated dataset handoff document.
- Update Python notebook documentation.
- Organize the data-cleaning notebook with clear sections.
- Maintain GitHub branch consistency.

## 5. Activities Performed

| Activity | Evidence | Status |
|---|---|---|
| VM dataset validation documentation | `vmCloud_validation_summary.csv` | Completed |
| Data-cleaning methodology | `data_cleaning_methodology.md` | Completed |
| Dataset handoff documentation | `dataset_handoff.md` | Completed |
| Python documentation | `Python/README.md` | Completed |
| Data-cleaning notebook organization | `FinOpsFlow_Data_Cleaning.ipynb` | Completed |
| GitHub commits and push | `dataset-cleaning` branch | Completed |

## 6. Dataset Understanding and Validation

**Serverless Architecture Metrics**
- 20,000 records and 12 original columns.
- Missing runtime values represented as `Unknown`.
- Missing optimization strategies represented as `Not Recorded`.
- No complete duplicate rows identified.

**VM Cloud Data**
- 2,000,000 records and 19 cleaned columns.
- Seven missing-value indicator columns added.
- Numeric missing values handled through median-based imputation.
- Missing categorical values and VM identifiers represented as `Unknown`.
- Timestamp validation and missing-value checks documented.
- No complete duplicate rows identified.

## 7. Technical Implementation

### Data-quality documentation
Reviewed validation outputs and documented missing timestamps, placeholder VM identifiers, numeric ranges and missing-value indicators.

### Data-cleaning methodology
Improved documentation explaining the cleaning process for both datasets, including chunk-based VM processing and median-imputation limitations.

### Dataset handoff
Prepared a handoff document describing dataset dimensions, analytical findings, validation information and interpretation cautions.

### Python documentation and notebook organization
Updated the Python README and organized the data-cleaning notebook into clearly defined sections while preserving its original 56 code cells.

## 8. Tools and Technologies

| Technology | Usage |
|---|---|
| Python | Data preparation and validation |
| Pandas and NumPy | Data cleaning and numerical analysis |
| Jupyter Notebook | Python development |
| Git | Version control |
| GitHub | Repository management |
| Git LFS | Large dataset tracking |
| Markdown | Documentation |

## 9. Key Findings and Outcomes

- Serverless cleaned dataset: 20,000 records and 12 columns.
- VM cleaned dataset: 2,000,000 records and 19 columns.
- Seven VM missing-value indicators preserve information about original missing values.
- VM validation documented 200,666 missing timestamps and 200,638 placeholder VM identifiers.
- Dataset handoff documentation provides guidance for interpreting analytical findings.
- The cleaning notebook now has 10 Markdown cells and 56 code cells.

## 10. Challenges and Resolutions

| Challenge | Resolution |
|---|---|
| Large VM dataset | Documented chunk-based processing. |
| Missing timestamps | Documented missingness and timestamp limitations. |
| Placeholder VM identifiers | Explained the use of `Unknown` values. |
| Dataset interpretation limitations | Added interpretation cautions to the handoff document. |
| Notebook organization | Added structured Markdown sections without removing original code cells. |
| GitHub collaboration | Maintained the `dataset-cleaning` branch and pushed updates. |

## 11. Project Progress Tracking

| Workstream | Status |
|---|---|
| Data Cleaning | Completed for current datasets |
| Data Validation | Completed for current documented checks |
| Python Documentation | Updated |
| Dataset Handoff | Completed |
| Data-cleaning Methodology | Updated |
| Data-cleaning Notebook Organization | Completed |
| SQL Analysis | Team workstream |
| Power BI Dashboard | Team workstream |
| Final Report and Presentation | Pending team completion |

## 12. Conclusion

Week 3 focused on strengthening the data preparation and documentation components of FinOpsFlow. I improved the data-cleaning methodology, documented VM validation results, prepared the dataset handoff, updated Python documentation and organized the data-cleaning notebook. These contributions provide a clearer foundation for subsequent analysis and collaboration.

The next phase will focus on reviewing the remaining Python deliverables and supporting the final project documentation.
