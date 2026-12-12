<img width="864" height="484" alt="Dashboard-Image" src="https://github.com/user-attachments/assets/6b975d86-75ad-4cca-bf75-1b8ff5f89fbd" />


# Recruitment Intelligence & Hiring Analytics Dashboard

An end-to-end data analytics portfolio project exploring the recruitment
lifecycle---from job applications and AI-assisted screening to
interviews, offers, and joining outcomes---using Python, PostgreSQL,
SQL, and Power BI.

> **Data disclaimer:** This project uses a fully synthetic demonstration
> dataset. It contains no real candidate or company records. AI
> screening scores and recommendations are simulated values, not
> predictions from a trained or validated hiring model. This project is
> for learning and portfolio demonstration only, not for real
> recruitment decisions.

## Project Overview

Recruitment teams need visibility into application sources, hiring
funnel movement, screening recommendations, interview outcomes, and
offer acceptance. This project organises recruitment data into related
tables, validates and analyses the data, and presents key metrics
through an interactive Power BI dashboard.

## Business Objectives

-   Monitor application volume and hiring outcomes.
-   Analyse the recruitment funnel from application to hire.
-   Compare application sources and hiring conversion.
-   Explore simulated AI screening scores and recommendation categories.
-   Review interview activity and scores by round.
-   Measure offer acceptance and time from application to joining.
-   Identify job titles receiving the highest application volumes.

## Tools & Technologies

  -----------------------------------------------------------------------
  Technology                          How it was used
  ----------------------------------- -----------------------------------
  Python (Pandas)                     Loaded, profiled, validated, and
                                      standardised the dataset

  Microsoft Excel                     Inspected worksheets and performed
                                      initial data checks

  PostgreSQL + pgAdmin                PostgreSQL stored the relational
                                      data and supported SQL analysis;
                                      pgAdmin was used as the graphical
                                      interface to manage the database
                                      and run queries

  Power BI                            Built the data model, DAX measures,
                                      interactive visuals, and dashboard

  Git & GitHub                        Managed project files and presented
                                      the portfolio project
  -----------------------------------------------------------------------

**Note:** PostgreSQL and pgAdmin are related but not the same product.
PostgreSQL is the database management system; pgAdmin is a graphical
administration tool used to connect to and manage PostgreSQL databases.

## Dataset

The project contains seven related CSV tables.

  ------------------------------------------------------------------------
  Table                                         Rows Description
  --------------------- ---------------------------- ---------------------
  `companies`                                     30 Company details and
                                                     industry

  `jobs`                                         180 Job postings,
                                                     departments,
                                                     locations, and salary
                                                     ranges

  `candidates`                                10,000 Candidate profiles,
                                                     education,
                                                     experience, and
                                                     skills

  `applications`                              12,000 Applications,
                                                     sources, stages, and
                                                     statuses

  `ai_screening`                              12,000 Simulated AI match
                                                     scores and screening
                                                     recommendations

  `interviews`                                 9,710 Interview rounds,
                                                     scores, and results

  `offers`                                     2,318 Offer details,
                                                     acceptance status,
                                                     and joining dates
  ------------------------------------------------------------------------

**Total records across the seven tables: 46,238.**

### Data Model

-   `companies.company_id` → `jobs.company_id` (one-to-many)
-   `jobs.job_id` → `applications.job_id` (one-to-many)
-   `candidates.candidate_id` → `applications.candidate_id`
    (one-to-many)
-   `applications.application_id` → `ai_screening.application_id`
-   `applications.application_id` → `interviews.application_id` (one
    application can have multiple interview rounds)
-   `applications.application_id` → `offers.application_id`

`offers.joining_date` is nullable for declined offers because they do
not result in a joining date.

## Data Preparation & Quality Checks

The preparation workflow included:

1.  Loading Excel worksheets into Pandas DataFrames.
2.  Checking row counts, data types, missing values, and duplicate rows.
3.  Reviewing primary-key and foreign-key consistency.
4.  Checking chronological order across application, screening,
    interview, offer, and joining dates.
5.  Standardising text fields and date types before exporting CSV files
    for PostgreSQL.

### Data Quality Notes

-   The source dataset was largely clean; preparation focused on
    validation and standardisation rather than claiming extensive error
    correction.
-   `offers.joining_date` is blank for declined offers by design.
-   Interview scores use a **1--5 scale**.
-   AI match scores use a **15--99 scale**; skills-match percentage uses
    a **0--100 scale**.
-   Multiple interview records for an application are expected because
    candidates can complete multiple rounds.

## SQL Analysis

PostgreSQL was used to answer questions such as:

-   How many applications, jobs, companies, and hires are recorded?
-   What is the distribution of application statuses?
-   Which sources generate the most applications?
-   What is hiring conversion by application source?
-   How many applications reach each recruitment stage?
-   How do AI recommendations relate to hiring outcomes?
-   What is the average AI match score by application status?
-   How many interviews take place in each round?
-   What are the offer acceptance and decline counts?

SQL concepts include joins, aggregations, `GROUP BY`, `CASE`,
conditional aggregation, subqueries, CTEs, and window functions where
appropriate.

## Power BI Dashboard

The overview report includes interactive filters for company, job title,
and application source.

### Overview Visuals

-   Recruitment funnel
-   Source of hire analysis
-   Application status distribution
-   AI recommendation distribution and hiring outcome comparison
-   Average AI match score by application status
-   Top 5 job titles by application volume
-   Offer acceptance distribution
-   Average time to hire
-   Interview round performance

### KPI Definitions

  -----------------------------------------------------------------------
  KPI                                 Definition
  ----------------------------------- -----------------------------------
  Total Applications                  Count of application records

  Total Jobs                          Count of job postings

  Total Companies                     Count of companies

  Total Hired                         Count of applications with hired
                                      outcome

  Hiring Rate                         Hired applications ÷ total
                                      applications

  Total Offers                        Count of offer records

  Offer Acceptance Rate               Accepted offers ÷ total offers

  Average Time to Hire                Average days from application date
                                      to joining date for accepted offers
                                      with a joining date

  Average AI Match Score              Average simulated AI match score in
                                      the selected filter context
  -----------------------------------------------------------------------

### Metric Interpretation

-   Hiring rate and offer acceptance rate use different denominators:
    applications and offers respectively.
-   Average time to hire is measured from **application date to joining
    date**, not offer date to joining date.
-   Interview scores are on a **1--5 scale**.
-   AI screening values are simulated. Similar average scores across
    hiring statuses are a property of this dataset, not evidence of
    real-world AI performance.

## Selected Findings

The following are descriptive results from this synthetic dataset:

-   12,000 application records across 180 jobs and 30 companies.
-   859 applications have a hired outcome, giving an overall hiring rate
    of approximately **7.16%**.
-   2,318 offers are recorded: 859 accepted and 1,459 declined.
-   Offer acceptance rate is approximately **37.06%**.
-   LinkedIn is the largest application source by volume in this
    dataset.
-   AI recommendation categories are `Recommend`, `Review`, and
    `Do Not Recommend`.
-   Average AI match scores by application status are close to one
    another; this dataset does not show meaningful separation in average
    score by final status.

These findings describe this synthetic dataset only and should not be
generalised to real recruitment operations.

## Suggested Repository Structure

``` text
recruitment-intelligence/
│
├── data/
│   ├── Companies.csv
│   ├── Jobs.csv
│   ├── Candidates.csv
│   ├── Applications.csv
│   ├── AI_Screening.csv
│   ├── Interviews.csv
│   └── Offers.csv
│
├── notebooks/
│   └── recruitment_data_analysis.ipynb
│
├── sql/
│   ├── recruitment_schema.sql
│   └── recruitment_analysis_queries.sql
│
├── powerbi/
│   └── Recruitment_Intelligence_Dashboard.pbix
│
├── images/
│   └── dashboard_overview.png
│
└── README.md
```

Adjust names to match the files actually committed. Do not commit
private data or credentials.

## How to Reproduce

1.  Clone or download the repository.

2.  Install the required Python packages:

    ``` bash
    pip install pandas openpyxl sqlalchemy psycopg2-binary
    ```

3.  Load and inspect the CSV files using the notebook in `notebooks/`.

4.  Create a PostgreSQL database and execute the schema script in
    `sql/`.

5.  Import the seven CSV files into their matching PostgreSQL tables.

6.  Run the SQL analysis queries.

7.  Open the Power BI `.pbix` file and configure the PostgreSQL
    connection if required.

Keep database usernames, passwords, host details, and other credentials
out of GitHub.

## Limitations

-   All records are synthetic and do not represent real people,
    companies, or recruitment events.
-   AI scores and recommendations are simulated demonstration fields,
    not model predictions.
-   The dataset is suitable for practising analytics and dashboard
    development, not for evaluating an actual hiring algorithm.
-   Relationships and metrics reflect the assumptions and structure of
    this demonstration dataset.

## Future Improvements

-   Add a dedicated hiring-funnel page with stage-to-stage conversion.
-   Add source-level hiring conversion and time-to-hire comparisons.
-   Add interview pass, fail, and pending analysis.
-   Add salary analysis by role, company, and department.
-   Improve navigation, tooltips, and drill-through pages.
-   Add automated data-quality tests and reproducible data-loading
    scripts.

## Author

**Jayesh Mahajan**\
B.Tech -- Data Science\
Aspiring Data Analyst \| SQL \| Python \| Excel \| Power BI \|
PostgreSQL

------------------------------------------------------------------------

*Built as a hands-on portfolio project demonstrating data preparation,
SQL analysis, data modelling, DAX, and business intelligence reporting.*
