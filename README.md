<img width="786" height="491" alt="Dashboard-Image" src="https://github.com/user-attachments/assets/acec8f17-00b4-41c3-b6ca-0296b3a550e8" />

# Recruitment Intelligence Analytics

**Tools:** PostgreSQL | SQL | Power BI | DAX  
**Domain:** Human Resources | Recruitment Analytics | AI Screening

## Project Overview

This project focuses on analyzing recruitment and hiring performance using structured recruitment data collected across multiple stages of the hiring process.

The objective is to understand how candidates move through the recruitment process, evaluate the effectiveness of different recruitment sources, analyze AI screening performance, and monitor interview and offer outcomes.

Using PostgreSQL, multiple recruitment datasets were imported, organized, validated, and analyzed through SQL queries. Relationships between companies, job postings, candidates, applications, AI screening records, interviews, and offers were explored to understand recruitment performance from different business perspectives.

SQL was used to perform business analysis using joins, aggregate functions, subqueries, Common Table Expressions (CTEs), CASE statements, and window functions. An interactive Power BI dashboard was developed to present recruitment KPIs, hiring trends, source performance, AI screening insights, interview outcomes, and offer acceptance metrics.

## Business Objectives

- Measure overall recruitment and application performance.
- Analyze candidate applications across different job positions.
- Identify the most effective recruitment sources.
- Evaluate application status and hiring outcomes.
- Analyze AI screening scores and recommendations.
- Understand interview performance and candidate evaluation trends.
- Monitor offer acceptance, rejection, and joining patterns.
- Calculate key recruitment KPIs and present insights through Power BI.

## Dataset

The project uses seven interconnected recruitment datasets.

| Dataset | Records | Description |
|---|---:|---|
| Companies | 30 | Company information |
| Jobs | 180 | Job postings and requirements |
| Candidates | 10,000 | Candidate profiles |
| Applications | 12,000 | Candidate application records |
| AI Screening | 12,000 | AI screening scores and recommendations |
| Interviews | 9,710 | Interview records and outcomes |
| Offers | 2,318 | Offer-related information |

**Total Records:** 46,238

**Data Note:** The project uses synthetic recruitment data created for analytical and demonstration purposes.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Data storage, database management, and validation |
| SQL | Data querying, business analysis, and KPI calculations |
| Power BI | Interactive dashboard development and visualization |
| DAX | Measures, calculated metrics, and KPI calculations |
| pgAdmin | PostgreSQL database administration |

## Project Workflow

### 1. Data Import & Validation

- Imported seven recruitment datasets into PostgreSQL.
- Checked record counts and database table structures.
- Validated relationships between companies, jobs, candidates, applications, interviews, and offers.
- Checked data consistency and identified data quality issues.
- Prepared structured datasets for business analysis.

### 2. SQL Business Analysis

Performed recruitment-related analysis using PostgreSQL and SQL.

Key analytical areas included:

- Recruitment source performance and application volume.
- Candidate application status and hiring outcomes.
- AI screening scores by application status.
- Recruitment trends across job positions.
- Interview rounds and interview outcomes.
- Offer acceptance and rejection analysis.
- Average time-to-hire calculations.
- Recruitment KPI and performance analysis.

**SQL Concepts Used:**

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Aggregate Functions
- CASE WHEN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER() and ranking techniques

### 3. Power BI Dashboard

Developed an interactive Recruitment Intelligence Dashboard to monitor recruitment performance and provide business insights.

**Dashboard Sections:**

- Overview
- Hiring Performance
- Recruitment Source Analysis
- AI Screening Analysis
- Interview Analysis
- Offers & Joining

**Key KPIs:**

- Total Applications
- Total Candidates
- Total Jobs
- Total Companies
- Total Offers
- Total Hired
- Hiring Rate
- Offer Acceptance Rate
- Average Time to Hire
- Average AI Match Score

**Dashboard Visualizations:**

- Application status distribution.
- Recruitment source performance.
- AI screening score analysis.
- AI match score by application status.
- Interview performance and outcomes.
- Offer acceptance and rejection analysis.
- Hiring trends and recruitment metrics.

**Interactive Features:**

- Company-level filtering.
- Job title filtering.
- Recruitment source filtering.
- Interactive slicers and KPI cards.
- Dynamic dashboard analysis.

## Key Analytical Findings

- Analyzed 12,000 applications across 180 job postings and 30 companies.
- Evaluated recruitment performance across six recruitment sources.
- LinkedIn generated the highest application volume with 3,823 applications.
- Analyzed 12,000 AI screening records to explore screening scores and recommendations.
- Examined 9,710 interview records to understand interview performance.
- Analyzed 2,318 offer records to evaluate offer-related outcomes.
- Evaluated candidate recruitment journeys across multiple hiring stages.

These findings are based on the synthetic dataset and its recorded recruitment metrics.

## Repository Structure

```text
Recruitment-Intelligence-Analytics/
│
├── Data/
│
├── Sql/
│
├── Power-BI/
│
├── Dashboard-Image.png
│
├── LICENSE
│
└── README.md
```

## How to Explore the Project

1. Clone or download the GitHub repository.
2. Install PostgreSQL and open pgAdmin.
3. Create a PostgreSQL database for the recruitment analytics project.
4. Import the seven recruitment datasets into their respective tables.
5. Execute the available SQL scripts to perform data validation and business analysis.
6. Open the Power BI dashboard file in Power BI Desktop.
7. Configure the data source and refresh the dashboard if required.
8. Explore recruitment metrics using interactive filters and visualizations.

## Project Status

The project includes PostgreSQL database integration, SQL-based recruitment analysis, KPI calculations, and an interactive Power BI dashboard.

The analytical workflow covers recruitment source analysis, application trends, AI screening insights, interview performance, and offer-related metrics.

## Limitations

- The datasets contain synthetic demonstration records.
- AI screening scores and recommendations are simulated.
- The project does not validate the predictive accuracy or fairness of an actual AI screening model.
- The findings should not be interpreted as real-world recruitment performance.


## Author

**Jayesh Mahajan**

**Technical Skills:** SQL | PostgreSQL | Power BI | DAX | Excel

LinkedIn: https://www.linkedin.com/in/jayesh-mahajan88
