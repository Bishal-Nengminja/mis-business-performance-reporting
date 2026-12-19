Business Requirements Document (BRD)

Project: MIS & Business Performance Reporting System

Project Name: MIS & Business Performance Reporting System
Project Type: Management Information System (MIS)
Project Category: Business Performance & Reporting
Project Version: 1.0
Status: Planned
Primary Tools: PostgreSQL, SQL, Python, Excel / Google Sheets, Google Looker Studio
Database Platform: Neon PostgreSQL
Development Environment: GitHub Codespaces
Documentation Platform: GitHub

---

1. Project Overview

The MIS & Business Performance Reporting System is designed to demonstrate how organizations collect, consolidate, analyze, and present business performance information to management.

Organizations require regular reports to monitor sales, departmental performance, operational targets, and key performance indicators.

However, preparing these reports manually can be time-consuming and may result in inconsistent calculations.

This project will develop a structured MIS reporting solution using PostgreSQL, SQL, Python, and browser-based dashboard tools.

The system will demonstrate practical skills required for MIS Assistant, Junior MIS Executive, Reporting Executive, and Business Reporting Assistant positions.

2. Business Background

Organizations regularly monitor business activities through performance reports.

Examples include:

- Daily sales reports.
- Monthly revenue reports.
- Department-wise performance reports.
- Target versus achievement reports.
- KPI monitoring reports.
- Management summary reports.

Management needs accurate and timely information to understand whether business activities are meeting established targets.

The proposed system will organize business performance data and generate standardized reports.

3. Problem Statement

The simulated organization faces the following reporting challenges:

1. Business data is maintained across different files.
2. Daily reporting requires repetitive manual work.
3. Management lacks a centralized performance overview.
4. Target versus achievement calculations are inconsistent.
5. Department-wise performance is difficult to compare.
6. Historical performance trends are not easily accessible.
7. Underperforming areas are not identified systematically.
8. Management reports are not standardized.

4. Project Objectives

1. Develop a structured MIS reporting database.
2. Consolidate business performance data.
3. Generate daily, weekly, and monthly reports.
4. Calculate business KPIs.
5. Compare actual performance with targets.
6. Monitor department-wise performance.
7. Identify performance gaps.
8. Generate management summary reports.
9. Develop an interactive performance dashboard.
10. Document the reporting process.

5. Project Scope

5.1 In Scope

- Business performance dataset preparation.
- Sales data management.
- Department-wise data organization.
- Target data management.
- KPI calculation.
- Actual versus target comparison.
- Daily reporting.
- Weekly reporting.
- Monthly reporting.
- Historical performance comparison.
- Exception reporting.
- Dashboard development.

5.2 Out of Scope

- Real-time enterprise reporting.
- Live ERP integration.
- Financial accounting system development.
- Automated corporate email distribution.
- Predictive sales forecasting.
- Production-level business intelligence infrastructure.

6. Stakeholders

Stakeholder| Responsibility
MIS Executive| Prepare and maintain reports
Reporting Executive| Generate periodic reports
Department Manager| Review departmental performance
Sales Team| Provide sales information
Operations Manager| Monitor business activities
Senior Management| Review KPIs and performance
Project Developer| Develop the reporting system

7. Functional Requirements

ID| Requirement| Description
FR-01| Data Collection| Collect business performance records
FR-02| Data Consolidation| Combine information from different sources
FR-03| Sales Management| Maintain sales information
FR-04| Target Management| Maintain department-wise targets
FR-05| KPI Calculation| Calculate defined business KPIs
FR-06| Target Comparison| Compare actual results with targets
FR-07| Department Reporting| Generate department-wise reports
FR-08| Trend Reporting| Compare performance across periods
FR-09| Exception Reporting| Identify performance below defined thresholds
FR-10| Dashboard Development| Present performance indicators visually

8. Non-Functional Requirements

8.1 Accuracy

All reports must use validated source data and documented calculation rules.

8.2 Consistency

The same KPI must follow the same calculation method across reporting periods.

8.3 Usability

Reports should be understandable to non-technical management users.

8.4 Maintainability

SQL queries and reporting logic should be reusable.

8.5 Performance

Reporting queries should execute efficiently on the selected dataset.

8.6 Security

Database credentials and sensitive information must not be exposed in public repositories.

9. Data Requirements

The project will use public or synthetic business performance data.

9.1 Proposed Data Entities

Entity| Important Fields
Departments| department_id, department_name
Employees| employee_id, department_id, designation
Sales| sale_id, sale_date, department_id, product_id, quantity, revenue
Products| product_id, product_name, category
Targets| target_id, department_id, reporting_period, target_amount
Reporting Calendar| date, week, month, quarter, year

9.2 Data Requirements

- Unique record identifiers.
- Valid reporting dates.
- Consistent department identifiers.
- Numeric sales and target values.
- Clearly defined reporting periods.
- Consistent currency units.
- Appropriate treatment of cancelled or refunded transactions.

10. Database Requirements

Database Platform: Neon PostgreSQL.

The database should support:

- Relational data structures.
- Primary and foreign key constraints.
- Sales and target records.
- Date-based reporting.
- SQL JOIN operations.
- GROUP BY and aggregate calculations.
- Common Table Expressions (CTEs).
- Window functions where appropriate.
- Views for recurring MIS reports.

11. Reporting Requirements

RPT-01: Daily MIS Report

- Daily sales.
- Daily revenue.
- Transaction count.
- Department-wise performance.
- Daily target achievement.

RPT-02: Weekly Performance Report

- Weekly revenue.
- Weekly sales volume.
- Department comparison.
- Performance changes.
- Target achievement.

RPT-03: Monthly MIS Report

- Monthly revenue.
- Monthly sales volume.
- Department-wise performance.
- Month-over-month comparison.
- Monthly target achievement.

RPT-04: Target vs Achievement Report

- Target amount.
- Actual amount.
- Achievement percentage.
- Performance gap.
- Above-target and below-target status.

RPT-05: Department Performance Report

- Department-wise revenue.
- Department-wise targets.
- Achievement percentage.
- Historical comparison.

RPT-06: Management Summary Report

- Overall performance.
- Major KPI indicators.
- Performance trends.
- Areas requiring management attention.

RPT-07: Exception Report

- Departments below target.
- Significant performance declines.
- Missing reporting periods.
- Unusual or invalid performance records.

12. Key Performance Indicators (KPIs)

KPI| Definition
Total Revenue| Sum of eligible sales revenue
Total Sales| Number of eligible sales transactions
Average Transaction Value| Total Revenue / Eligible Transactions
Target Achievement| Actual Revenue / Target Revenue × 100
Performance Gap| Actual Revenue - Target Revenue
Revenue Growth| Change in revenue compared with previous period
Department Contribution| Department Revenue / Total Revenue × 100
Reporting Completeness| Received reporting records / Expected reporting records × 100

KPI calculations must define their reporting periods, exclusions, and comparison rules.

If profit data is not available, profit-related KPIs must not be presented as actual measured results.

13. Technical Requirements

SQL / PostgreSQL

- Database creation.
- Table relationships.
- Data validation.
- Sales aggregation.
- Target comparison.
- KPI calculations.
- Date-based reporting.
- CTEs and window functions.
- Reporting views.

Python

- CSV ingestion.
- Dataset inspection.
- Data preprocessing.
- Data validation.
- Database import.
- Reusable functions.
- Logging and execution summaries.

GitHub

- SQL reporting scripts.
- Python scripts.
- Documentation.
- Dataset descriptions.
- KPI definitions.
- Report samples.
- Commit history.

Dashboard

Google Looker Studio will be used for browser-based management reporting, subject to connector and data-source availability.

14. Expected Deliverables

1. Business Requirements Document.
2. Data Dictionary.
3. Database Schema.
4. Business Performance Dataset.
5. PostgreSQL Database.
6. SQL Scripts.
7. Python Scripts.
8. Daily MIS Report.
9. Weekly Performance Report.
10. Monthly MIS Report.
11. Target vs Achievement Report.
12. KPI Report.
13. Exception Report.
14. Management Dashboard.
15. Final Documentation.

15. Acceptance Criteria

The project will be considered complete when:

1. The business performance database is implemented.
2. Sales and target records are stored correctly.
3. Daily, weekly, and monthly reports can be generated.
4. KPI calculations produce validated results.
5. Actual performance can be compared with targets.
6. Department-wise performance can be reviewed.
7. Performance exceptions can be identified.
8. Dashboard values match SQL reporting results.
9. Reporting logic is documented.
10. Project files are organized in GitHub.

16. Project Assumptions

- The project represents a simulated business organization.
- Public or synthetic datasets will be used.
- Reporting rules will be defined before KPI calculations.
- The reporting currency will be consistent.
- Neon PostgreSQL will serve as the primary database.
- Python will be used for data preparation and processing.
- Google Looker Studio will be evaluated for dashboard development.

17. Project Limitations

- The system is a portfolio simulation.
- It is not connected to a live company's ERP system.
- Reporting depends on the availability and quality of source data.
- Dashboard updates may require manual data refresh or export.
- KPI results are limited to the available dataset.

18. Expected Business Outcomes

The completed project should demonstrate the ability to:

- Prepare standardized MIS reports.
- Consolidate business data.
- Calculate and monitor KPIs.
- Compare actual performance against targets.
- Identify reporting exceptions.
- Present business performance information.
- Support management reporting requirements.

---

End of Business Requirements Document
