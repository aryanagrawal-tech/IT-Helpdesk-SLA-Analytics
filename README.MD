# IT Helpdesk & SLA Analytics

## Project Overview

**IT Helpdesk & SLA Analytics** is an end-to-end Data Analytics project that analyzes IT support ticket data to evaluate ticket resolution efficiency, SLA compliance, support team performance, agent workload, and customer satisfaction.

The project uses Excel, MySQL, Python, and Power BI to transform raw support ticket data into meaningful business insights and interactive dashboards.

The objective is to help organizations understand IT support operations, identify performance gaps, and improve service quality.

**Project Details**

- **Dataset:** 1,200 synthetic IT support tickets
- **Agents:** 20
- **Departments:** 8
- **Year:** 2025
- **Database:** MySQL 8.0
- **Project Type:** End-to-End Data Analytics

---

## Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| Microsoft Excel | Data analysis, PivotTables, KPIs and dashboard |
| MySQL 8.0 | Database management and SQL analysis |
| Python | Exploratory Data Analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Power BI | Interactive business intelligence dashboard |
| DAX | KPI calculations and measures |
| Git & GitHub | Version control and project management |

---

## Project Structure

```text
IT_Helpdesk_SLA_Analytics/
│
├── dataset/
│   ├── IT_Helpdesk_SLA_Analytics_Dataset.xlsx
│   └── agents.csv
│
├── excel/
│
├── powerbi/
│
├── python/
│   ├── python_eda.ipynb
│   ├── requirements.txt
│   └── outputs/
│
├── screenshots/
│   └── excel_dashboard.png
│
├── sql/
│   ├── database/
│   │   ├── tickets.csv
│   │   └── agents.csv
│   │
│   └── queries/
│       ├── basic_sql_analysis.sql
│       ├── intermediate_sql_analysis.sql
│       └── advanced_sql_analysis.sql
│
└── README.md
```

---

## Dataset Description

The project uses a synthetic dataset containing 1,200 IT support ticket records generated for analytical practice.

The Excel workbook contains the following sheets:

- **Tickets:** Ticket records and support information.
- **Agents:** Agent details, support teams, regions, and hire dates.
- **Departments:** Department reference information.
- **SLA_Rules:** First-response and resolution SLA targets.
- **Read_Me:** Dataset documentation.
- **Status_Analysis:** Ticket status distribution.
- **Priority_Analysis:** Ticket priority distribution.
- **Category_Analysis:** Ticket category distribution.
- **Department_Analysis:** Department-wise ticket distribution.
- **Channel_Analysis:** Support channel distribution.
- **SLA_Summary:** SLA metrics and business KPIs.

### Key Ticket Attributes

- Ticket ID
- Created Date
- First Response Date
- Resolution Date
- Requester ID
- Department ID
- Agent ID
- Category and Subcategory
- Priority
- Status
- Support Channel
- Customer Satisfaction Rating
- First Response Hours
- Resolution Hours
- First Response SLA
- Resolution SLA
- Overall SLA

**Data Note:** All records are synthetic and do not represent real customers or company data.

---

## Business Objectives

1. Analyze overall ticket volume and status distribution.
2. Identify high-priority and unresolved tickets.
3. Measure average first-response and resolution times.
4. Evaluate SLA compliance across ticket priorities.
5. Analyze agent workload and support team performance.
6. Compare ticket volume across departments and categories.
7. Analyze customer satisfaction patterns.
8. Identify operational improvement opportunities through data-driven insights.

---

## Key Performance Indicators (KPIs)

The project tracks the following business KPIs:

- Total Tickets
- Open Tickets
- Resolved and Closed Tickets
- SLA Compliance Percentage
- Average First Response Time
- Average Resolution Time
- High-Priority Tickets
- Average Customer Satisfaction
- Total Agents
- Total Departments
- SLA Met Tickets
- SLA Breached Tickets

---

## Project Analysis & Implementation

### 1. Excel Analysis – Completed

Excel was used for initial data exploration, calculations, PivotTable analysis, and dashboard development.

**Activities Completed:**

- Imported and explored the dataset.
- Checked missing values and duplicate ticket IDs.
- Created calculated columns for response and resolution hours.
- Calculated first-response and resolution SLA status.
- Created overall SLA classification.
- Performed PivotTable analysis.
- Analyzed ticket status, priority, category, department, and support channel.
- Calculated key business KPIs.
- Created an Excel dashboard with KPI cards and charts.

**Excel Dashboard**

![Excel Dashboard](screenshots/excel_dashboard.png)

### 2. SQL Analysis – Completed

MySQL 8.0 was used to create the database, import records, validate relationships, and perform business analysis.

**Activities Completed:**

- Created the `it_helpdesk_sla` database.
- Created database tables.
- Imported 1,200 ticket records.
- Imported 20 agent records.
- Verified ticket and agent relationships.
- Performed basic SQL analysis.
- Performed intermediate SQL analysis.
- Performed advanced SQL analysis.

**SQL Concepts Used:**

- SELECT, WHERE, ORDER BY
- GROUP BY and aggregate functions
- COUNT, SUM, AVG
- INNER JOIN
- LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()

**Business Analysis Performed:**

- Monthly ticket trends.
- SLA compliance analysis.
- Agent performance analysis.
- Department performance analysis.
- Ticket resolution time analysis.
- Customer satisfaction analysis.

### 3. Python Exploratory Data Analysis – Completed

Python was used to explore the dataset, calculate KPIs, validate data, and generate analytical outputs.

**Libraries Used:**

- Pandas
- NumPy
- Matplotlib
- Seaborn

**Activities Completed:**

- Loaded and inspected the dataset using Pandas.
- Explored data structure and data types.
- Checked missing values and duplicate records.
- Performed exploratory data analysis.
- Calculated key business KPIs.
- Analyzed ticket status and priority distributions.
- Analyzed ticket categories and monthly trends.
- Evaluated SLA compliance.
- Analyzed first-response and resolution times.
- Analyzed customer satisfaction.
- Generated CSV outputs for further reporting.

**Key Python Findings:**

- Total Tickets: 1,200
- Open Tickets: 96
- Resolved and Closed Tickets: 907
- High and Critical Priority Tickets: 287
- SLA Compliance: 53.47%
- Average First Response Time: 3.54 hours
- Average Resolution Time: 26.68 hours
- Average Customer Satisfaction: 3.66/5

### 4. Power BI Dashboard – Completed

Power BI was used to develop an interactive dashboard for monitoring IT helpdesk performance and SLA metrics.

**Activities Completed:**

- Imported and prepared data using Power Query.
- Checked data types and data quality.
- Created relationships between relevant tables.
- Developed DAX measures.
- Created KPI cards.
- Designed analytical charts and visuals.
- Added interactive slicers.
- Applied dashboard formatting and theme.
- Validated dashboard KPIs against Python and Excel results.

**Dashboard KPIs Include:**

- Total Tickets
- Open Tickets
- Resolved Tickets
- SLA Compliance
- Average Resolution Time
- Average First Response Time
- Customer Satisfaction
- High-Priority Tickets

---

## Key Business Findings

Based on the completed analysis:

| Metric | Result |
|---|---:|
| Total Tickets | 1,200 |
| Open Tickets | 96 |
| Resolved Tickets | 508 |
| Closed Tickets | 399 |
| Resolved + Closed | 907 |
| High-Priority Tickets | 287 |
| SLA Met | 485 |
| SLA Breached | 422 |
| SLA Pending | 293 |
| SLA Compliance | 53.47% |
| Average First Response | 3.54 hours |
| Average Resolution | 26.68 hours |
| Customer Satisfaction | 3.66/5 |
| Total Agents | 20 |
| Total Departments | 8 |

### Additional Insights

- Medium-priority tickets represent the largest priority group, with 582 tickets.
- Hardware is the largest ticket category, with 270 tickets.
- July recorded the highest monthly ticket volume, with 113 tickets.
- November recorded the lowest monthly ticket volume, with 84 tickets.
- April had the highest monthly SLA compliance at 71.08%.
- December had the lowest monthly SLA compliance at 45.78%.

### SLA Calculation Methodology

SLA compliance is calculated by excluding pending tickets from the denominator.

\[
\text{SLA Compliance} =
\frac{\text{SLA Met}}{\text{SLA Met}+\text{SLA Breached}}
\times 100
\]

\[
=\frac{485}{485+422}\times100
=53.47\%
\]

SLA calculations use elapsed calendar hours rather than business hours.

---

## Project Status

| Phase | Status |
|---|---|
| Dataset Preparation | Completed |
| Excel Analysis | Completed |
| Excel Dashboard | Completed |
| SQL Database Setup | Completed |
| SQL Analysis | Completed |
| Python EDA | Completed |
| Power BI Dashboard | Completed |
| KPI Validation | Completed |
| Final Documentation | In Progress |

---

## Key Learnings

Through this project, I gained practical experience in:

- Data cleaning and validation.
- Database creation and data importing.
- Writing SQL queries for business analysis.
- Using joins, CTEs, subqueries, and window functions.
- Exploratory Data Analysis using Python.
- KPI calculation and business reporting.
- Creating Excel dashboards.
- Building interactive Power BI dashboards.
- Translating analytical results into business insights.
- Maintaining an end-to-end analytics project using Git and GitHub.

---

## Disclaimer

This project uses synthetic data created for educational and portfolio purposes. It does not contain actual company operations, confidential information, or real customer records.

---

## Author

**Aryan Agrawal**

BSc IT (Honours) | Aspiring Data Analyst

**GitHub:** [aryanagrawal-tech](https://github.com/aryanagrawal-tech)