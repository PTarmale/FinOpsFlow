# WEEK 1 – PROJECT PROGRESS REPORT

**Project Name:** FinOpsFlow – Cloud Cost Intelligence & Unit Economics Engine  
**Organization:** Infotact Solutions  
**Internship Role:** Data Associate L1 – Data Analytics  
**Week:** 1  
**Reporting Period:** 10 December 2026 – 16 December 2026

---

## 1. Introduction

During the first week of the FinOpsFlow project, the primary focus was on understanding the project requirements, collecting suitable datasets, performing data exploration and cleaning, and organizing the project repository on GitHub.

The objective was to prepare reliable datasets for further analysis and Power BI dashboard development.

## 2. Objectives

- Understand the FinOpsFlow project requirements.
- Identify suitable datasets related to cloud computing and cost analysis.
- Explore and understand the selected datasets.
- Perform data cleaning and preprocessing using Python.
- Validate the cleaned datasets.
- Maintain project files and documentation on GitHub.

## 3. Work Completed

### 3.1 Dataset Collection

Selected two datasets for the project:

**Dataset 1: Serverless Architecture Metrics**
- Contains 20,000 records and 12 original columns.
- Includes serverless function information, runtime environments, memory allocation, invocations, execution duration, error rates and recorded costs.

**Dataset 2: VM Cloud Data**
- Contains 2,000,000 records and 12 original columns.
- Includes CPU usage, memory usage, network traffic, power consumption, execution time and energy efficiency.

### 3.2 Data Exploration

- Inspected dataset structures and column names.
- Checked data types and statistical summaries.
- Identified missing values.
- Checked duplicate records and identifiers.
- Examined categorical and numerical columns.

### 3.3 Data Cleaning Using Python

Used Python and Pandas in Jupyter Notebook to perform data preprocessing.

The following activities were completed:

- Removed duplicate records where applicable.
- Handled missing numerical and categorical values.
- Standardized categorical values.
- Converted numerical columns into appropriate data types.
- Standardized cold-start values into Boolean format.
- Converted VM timestamps into datetime format.
- Added missing-value indicator columns for numerical VM attributes.
- Performed validation checks on cleaned datasets.

### 3.4 GitHub Repository Management

Created and organized the FinOpsFlow GitHub repository.

Completed activities:
- Created the project folder structure.
- Created a separate `dataset-cleaning` branch.
- Added the Python folder and README documentation.
- Uploaded the Jupyter Notebook containing data-cleaning code.
- Uploaded the cleaned serverless dataset.
- Uploaded the large cleaned VM dataset using Git LFS.
- Maintained project changes through Git commits and pushes.

## 4. Tools and Technologies Used

- Python
- Pandas
- NumPy
- Jupyter Notebook
- Git
- GitHub
- Git Large File Storage (Git LFS)

## 5. Challenges Faced

- Handling missing values in large datasets.
- Processing a dataset containing approximately 2 million records.
- Managing large CSV files.
- Understanding GitHub branches and repository management.
- Uploading large datasets using Git LFS.

## 6. Learning Outcomes

During the first week, I gained practical experience in:

- Data collection and exploration.
- Data cleaning and preprocessing.
- Handling large datasets using Pandas.
- Working with Jupyter Notebook.
- Using Git and GitHub for version control.
- Managing large files through Git LFS.
- Maintaining project documentation.

## 7. Work Planned for Next Week

- Perform exploratory data analysis (EDA).
- Analyze cloud resource utilization metrics.
- Analyze serverless recorded cost metrics.
- Calculate relevant KPIs.
- Identify patterns and meaningful insights.
- Coordinate with the team responsible for Power BI dashboard development.

## 8. Project Repository

**GitHub:** https://github.com/PTarmale/FinOpsFlow

**Branch:** `dataset-cleaning`

## 9. Conclusion

The first week of the FinOpsFlow project focused on dataset collection, exploration, cleaning and GitHub repository setup. Both selected datasets were cleaned and validated, and the associated Python notebook and documentation were organized in the repository.

This work establishes the foundation for the next phase of exploratory data analysis and dashboard development.