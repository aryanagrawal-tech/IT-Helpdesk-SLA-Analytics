# IT Helpdesk & SLA Analytics

## Project Overview

The **IT Helpdesk & SLA Analytics** project analyzes IT support ticket data to evaluate support team performance, ticket resolution efficiency, SLA compliance, agent workload, and customer satisfaction.

The goal is to generate meaningful business insights that can help organizations improve IT support operations and service quality.

**Dataset:** 1,200 synthetic IT support tickets  
**Agents:** 20  
**Year:** 2025

## Tools & Technologies

- Microsoft Excel
- MySQL 8.0
- Python (Pandas, NumPy) – Upcoming
- Power BI – Upcoming
- Git & GitHub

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
│
├── screenshots/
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

## Dataset Description

The project uses a synthetic dataset containing 1,200 IT support tickets generated for analytical practice.

The Excel workbook includes the following sheets:

- **Tickets:** Ticket records and support information.
- **Agents:** Agent details, support teams, regions, and hire dates.
- **Departments:** Department reference information.
- **SLA_Rules:** First-response and resolution SLA targets.
- **Read_Me:** Dataset documentation.

### Key Ticket Attributes

- Ticket ID
- Created Date
- First Response Date
- Resolution Date
- Department ID
- Agent ID
- Category and Subcategory
- Priority
- Status
- Support Channel
- Customer Satisfaction Rating

*Note: All records are synthetic and do not represent real customers or company data.*

## Business Objectives

1. Analyze overall ticket volume and status distribution.
2. Identify high-priority and unresolved tickets.
3. Measure first-response and resolution times.
4. Evaluate SLA compliance across priorities and departments.
5. Compare agent and support team performance.
6. Identify ticket categories with longer resolution times.
7. Analyze customer satisfaction patterns.
8. Identify operational improvement opportunities.

## Key Performance Indicators (KPIs)

- Total Tickets
- Open Tickets
- Resolved Tickets
- SLA Compliance Percentage
- Average First Response Time
- Average Resolution Time
- High-Priority Tickets
- Average Customer Satisfaction

## Project Progress

### 1. Excel Analysis – Completed

- Imported and explored the dataset.
- Checked missing values and duplicate ticket IDs.
- Created calculated columns for response and resolution hours.
- Calculated first-response and resolution SLA status.
- Created overall SLA classification.
- Performed PivotTable analysis for ticket status, priority, category, department, and channel.
- Calculated key business KPIs.

### 2. SQL Analysis – Completed

- Created the MySQL database and tables.
- Imported 1,200 ticket records and 20 agent records.
- Verified ticket and agent relationships.
- Performed basic SQL analysis.
- Performed intermediate SQL analysis.
- Performed advanced SQL analysis using:
  - Common Table Expressions (CTEs)
  - Subqueries
  - Window Functions (`RANK`)
  - INNER JOIN
  - LEFT JOIN for database validation
- Analyzed monthly ticket trends, SLA compliance, agent performance, department performance, resolution time, and customer satisfaction.

### 3. Python EDA – Upcoming

Planned activities:

- Data loading and inspection using Pandas.
- Data cleaning and validation.
- Exploratory analysis using Pandas and NumPy.
- KPI calculations.
- Business insight extraction.

### 4. Power BI Dashboard – Upcoming

Planned activities:

- Data preparation using Power Query.
- DAX measures and KPI calculations.
- Interactive dashboard development.
- Business performance reporting.

## Initial Business Findings

Based on the completed Excel and SQL analysis:

- Total tickets: 1,200.
- Resolved and closed tickets: 907.
- Open tickets: 96.
- High and critical priority tickets: 287.
- Average first-response time: 3.54 hours.
- Average resolution time: 26.68 hours.
- Average customer satisfaction: 4.00 out of 5.
- Overall SLA compliance: 53.47%.

**SLA calculation methodology:** Pending tickets are excluded from the SLA compliance denominator. Compliance is calculated using tickets classified as Met or Breached.

## Project Status

| Phase | Status |
|---|---|
| Dataset Preparation | Completed |
| Excel Analysis | Completed |
| SQL Analysis | Completed |
| Python EDA | Upcoming |
| Power BI Dashboard | Upcoming |
| Final Business Recommendations | Upcoming |
| Documentation & Portfolio Finalization | In Progress |

## Disclaimer

This project uses synthetic data created for educational and portfolio purposes. It is not based on actual company operations or customer records.