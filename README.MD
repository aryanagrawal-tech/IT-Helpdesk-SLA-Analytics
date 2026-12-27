# IT Helpdesk & SLA Analytics

## Project Overview
An intermediate-level Data Analytics portfolio project focused on analyzing IT helpdesk ticket data, monitoring SLA performance, and identifying operational trends.

The project uses a synthetic dataset of 1,200 IT support tickets generated for learning and portfolio purposes.

## Business Objectives
- Analyze ticket volume and status distribution.
- Identify high-priority ticket trends.
- Monitor first-response and resolution SLA performance.
- Compare ticket volumes across categories and departments.
- Evaluate support team performance indicators.

## Tools & Technologies
- Microsoft Excel
- MySQL 8.0
- Python (Planned)
- Power BI (Planned)

## Dataset
The dataset contains 1,200 synthetic support tickets from 2025.

It includes:
- Ticket details and timestamps
- Requester, department, and agent IDs
- Category and priority
- Ticket status and support channel
- Customer satisfaction ratings
- First-response and resolution times
- SLA performance indicators

## Excel Analysis — Completed
Performed data quality checks, created calculated columns, and built PivotTables.

Analysis includes:
- Ticket status distribution
- Priority distribution
- Category-wise analysis
- Department-wise analysis
- Channel-wise analysis
- SLA performance summary

### Key Findings
- Total Tickets: 1,200
- Resolved and Closed Tickets: 907
- Open Tickets: 96
- High and Critical Priority Tickets: 287
- Overall SLA Compliance: 53.47% (excluding pending tickets)
- Average First Response Time: 3.54 hours
- Average Resolution Time: 26.68 hours
- Average Customer Satisfaction: 4.00 / 5

## SQL Analysis — In Progress
- Created MySQL database and tickets table.
- Imported and validated all 1,200 ticket records.
- Completed basic analysis queries for:
  - Status distribution
  - Priority distribution
  - Category-wise ticket analysis
  - Department-wise ticket analysis

Further SQL analysis is planned.

## Upcoming Work
- Advanced SQL analysis
- Python Exploratory Data Analysis (EDA)
- Interactive Power BI dashboard
- Business insights and recommendations
- Project documentation and screenshots

## Project Structure
```text
IT_Helpdesk_SLA_Analytics/
├── dataset/
├── excel/
├── powerbi/
├── python/
├── screenshots/
├── sql/
│   ├── database/
│   └── queries/
└── README.md
```

## Important Note
This project uses synthetic data. It does not contain real company or customer records.