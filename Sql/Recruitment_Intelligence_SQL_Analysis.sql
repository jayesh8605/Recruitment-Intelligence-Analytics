
/*
========================================================
PROJECT: RECRUITMENT INTELLIGENCE & HIRING ANALYTICS
DATABASE: recruitai_db
PURPOSE: SQL BUSINESS ANALYSIS
TOTAL QUERIES: 16
========================================================

TABLES USED:
1. companies
2. jobs
3. candidates
4. applications
5. ai_screening
6. interviews
7. offers

NOTE:
Execute each SELECT query separately.
Do not execute the entire script as one query
if you want to inspect each result individually.
*/


/* ======================================================
   PART 1: DATABASE UNDERSTANDING
   ====================================================== */


/*
Q1. TOTAL RECORDS IN ALL TABLES

Purpose:
Checks the total number of records in all 7 tables.
Useful for validating successful data imports.
*/

SELECT 'Companies' AS table_name, COUNT(*) AS total_records FROM companies
UNION ALL
SELECT 'Jobs', COUNT(*) FROM jobs
UNION ALL
SELECT 'Candidates', COUNT(*) FROM candidates
UNION ALL
SELECT 'Applications', COUNT(*) FROM applications
UNION ALL
SELECT 'AI Screening', COUNT(*) FROM ai_screening
UNION ALL
SELECT 'Interviews', COUNT(*) FROM interviews
UNION ALL
SELECT 'Offers', COUNT(*) FROM offers;


/*
Q2. APPLICATIONS OVERVIEW

Purpose:
Calculates total applications, unique candidates
and unique jobs.

Business Use:
Understand recruitment application volume
and candidate reach.
*/

SELECT
    COUNT(*) AS total_applications,
    COUNT(DISTINCT candidate_id) AS unique_candidates,
    COUNT(DISTINCT job_id) AS unique_jobs
FROM applications;


/*
Q3. DUPLICATE APPLICATION CHECK

Purpose:
Identifies candidates who applied more than once
for the same job.

Business Use:
Detect potential duplicate applications.
Note: Multiple applications by one candidate
for different jobs are valid.
*/

SELECT
    candidate_id,
    job_id,
    COUNT(*) AS application_count
FROM applications
GROUP BY candidate_id, job_id
HAVING COUNT(*) > 1
ORDER BY application_count DESC;


/* ======================================================
   PART 2: RECRUITMENT SOURCE ANALYSIS
   ====================================================== */


/*
Q4. SOURCE-WISE APPLICATION AND HIRING CONVERSION

Purpose:
Calculates applications, successful hires
and hiring conversion percentage for each source.

Business Use:
Compare LinkedIn, Referral, Campus,
Company Website and other recruitment channels.
*/

SELECT
    source,
    COUNT(*) AS total_applications,
    COUNT(*) FILTER (
        WHERE application_status = 'Hired'
    ) AS total_hired,
    ROUND(
        COUNT(*) FILTER (
            WHERE application_status = 'Hired'
        ) * 100.0 / COUNT(*),
        2
    ) AS hiring_conversion_pct
FROM applications
GROUP BY source
ORDER BY total_hired DESC;


/*
Q5. TOP APPLICATION GENERATING SOURCE

Purpose:
Finds the recruitment source generating
the highest number of applications.

Business Use:
Identify the largest candidate acquisition channel.
*/

SELECT
    source,
    COUNT(*) AS total_applications
FROM applications
GROUP BY source
ORDER BY total_applications DESC
LIMIT 1;


/* ======================================================
   PART 3: RECRUITMENT FUNNEL ANALYSIS
   ====================================================== */


/*
Q6. APPLICATION STATUS DISTRIBUTION

Purpose:
Counts applications by their final status
and calculates their percentage of total applications.

Business Use:
Understand how applications are distributed
across hiring outcomes.
*/

SELECT
    application_status,
    COUNT(*) AS total_applications,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM applications),
        2
    ) AS percentage
FROM applications
GROUP BY application_status
ORDER BY total_applications DESC;


/*
Q7. RECRUITMENT STAGE DISTRIBUTION

Purpose:
Counts applications at each current recruitment stage.

Business Use:
Understand the number of applications
at Screening, Interview, Offer and Withdrawn stages.

Note:
This is current-stage distribution,
not a historical stage conversion funnel.
*/

SELECT
    current_stage,
    COUNT(*) AS total_applications
FROM applications
GROUP BY current_stage
ORDER BY total_applications DESC;


/* ======================================================
   PART 4: JOB AND COMPANY PERFORMANCE
   ====================================================== */


/*
Q8. TOP 10 JOBS BY APPLICATION VOLUME

Purpose:
Finds the 10 jobs receiving the highest
number of applications.

Business Use:
Identify popular job openings
and compare application demand across companies.
*/

SELECT
    j.job_id,
    j.job_title,
    c.company_name,
    COUNT(a.application_id) AS total_applications
FROM jobs j
JOIN companies c
    ON j.company_id = c.company_id
LEFT JOIN applications a
    ON j.job_id = a.job_id
GROUP BY
    j.job_id,
    j.job_title,
    c.company_name
ORDER BY total_applications DESC
LIMIT 10;


/*
Q9. COMPANY-WISE HIRING PERFORMANCE

Purpose:
Calculates total applications and hires
for each company.

Business Use:
Compare hiring activity and hiring volume
across companies.
*/

SELECT
    c.company_name,
    COUNT(a.application_id) AS total_applications,
    COUNT(*) FILTER (
        WHERE a.application_status = 'Hired'
    ) AS total_hired
FROM companies c
JOIN jobs j
    ON c.company_id = j.company_id
LEFT JOIN applications a
    ON j.job_id = a.job_id
GROUP BY c.company_name
ORDER BY total_hired DESC;


/* ======================================================
   PART 5: AI SCREENING ANALYSIS
   ====================================================== */


/*
Q10. AI RECOMMENDATION VS HIRING OUTCOMES

Purpose:
Compares AI screening recommendations
with actual application hiring outcomes.

Business Use:
Explore whether recommended candidates
show different hiring conversion rates.

Important:
AI scores and recommendations in this project
are synthetic demo data, not validated AI predictions.
This analysis does not establish causation.
*/

SELECT
    s.screening_recommendation,
    COUNT(*) AS total_screened,
    COUNT(*) FILTER (
        WHERE a.application_status = 'Hired'
    ) AS total_hired,
    ROUND(
        COUNT(*) FILTER (
            WHERE a.application_status = 'Hired'
        ) * 100.0 / COUNT(*),
        2
    ) AS hiring_conversion_pct
FROM ai_screening s
JOIN applications a
    ON s.application_id = a.application_id
GROUP BY s.screening_recommendation
ORDER BY hiring_conversion_pct DESC;


/*
Q11. AVERAGE AI MATCH SCORE BY HIRING OUTCOME

Purpose:
Calculates average AI match score
for each application status.

Business Use:
Explore the relationship between match scores
and hiring outcomes.
*/

SELECT
    a.application_status,
    COUNT(*) AS total_applications,
    ROUND(AVG(s.ai_match_score), 2) AS avg_ai_match_score
FROM applications a
JOIN ai_screening s
    ON a.application_id = s.application_id
GROUP BY a.application_status
ORDER BY avg_ai_match_score DESC;


/* ======================================================
   PART 6: INTERVIEW AND OFFER ANALYSIS
   ====================================================== */


/*
Q12. INTERVIEW RESULT ANALYSIS

Purpose:
Counts Pass, Fail and Pending interview results
and calculates average interview scores.

Business Use:
Understand overall interview performance.
Interview scores are on a 1-to-5 scale.
*/

SELECT
    interview_result,
    COUNT(*) AS total_interviews,
    ROUND(AVG(interview_score), 2) AS avg_interview_score
FROM interviews
GROUP BY interview_result
ORDER BY total_interviews DESC;


/*
Q13. INTERVIEW ROUND PERFORMANCE

Purpose:
Calculates total interviews, average score,
passes and failures for each interview round.

Business Use:
Compare candidate performance
across different interview rounds.
*/

SELECT
    interview_round,
    COUNT(*) AS total_interviews,
    ROUND(AVG(interview_score), 2) AS avg_score,
    COUNT(*) FILTER (
        WHERE interview_result = 'Pass'
    ) AS total_passed,
    COUNT(*) FILTER (
        WHERE interview_result = 'Fail'
    ) AS total_failed
FROM interviews
GROUP BY interview_round
ORDER BY interview_round;


/*
Q14. OFFER ACCEPTANCE RATE

Purpose:
Calculates total offers, accepted offers,
declined offers and offer acceptance percentage.

Business Use:
Measure how effectively offers
are converted into accepted offers.
*/

SELECT
    COUNT(*) AS total_offers,
    COUNT(*) FILTER (
        WHERE offer_status = 'Accepted'
    ) AS accepted_offers,
    COUNT(*) FILTER (
        WHERE offer_status = 'Declined'
    ) AS declined_offers,
    ROUND(
        COUNT(*) FILTER (
            WHERE offer_status = 'Accepted'
        ) * 100.0 / COUNT(*),
        2
    ) AS acceptance_rate_pct
FROM offers;


/* ======================================================
   PART 7: TIME AND SALARY ANALYSIS
   ====================================================== */


/*
Q15. AVERAGE APPLICATION-TO-JOINING TIME

Purpose:
Calculates the average number of days
between application date and joining date
for accepted offers.

Business Use:
Understand the overall elapsed time
from application to joining.

Note:
This is application-to-joining time,
not the strict time-to-hire metric.
*/

SELECT
    ROUND(
        AVG(o.joining_date - a.application_date),
        2
    ) AS avg_days_application_to_joining
FROM applications a
JOIN offers o
    ON a.application_id = o.application_id
WHERE
    o.offer_status = 'Accepted'
    AND o.joining_date IS NOT NULL;


/*
Q16. AVERAGE OFFERED SALARY BY COMPANY

Purpose:
Calculates the number of offers
and average offered salary for each company.

Business Use:
Compare offered compensation
across companies.

Salary is displayed in INR.
*/

SELECT
    c.company_name,
    COUNT(o.offer_id) AS total_offers,
    ROUND(AVG(o.offered_salary_inr), 2) AS avg_offered_salary_inr
FROM companies c
JOIN jobs j
    ON c.company_id = j.company_id
JOIN applications a
    ON j.job_id = a.job_id
JOIN offers o
    ON a.application_id = o.application_id
GROUP BY c.company_name
ORDER BY avg_offered_salary_inr DESC;


/* ======================================================
   END OF RECRUITMENT INTELLIGENCE SQL ANALYSIS
   ====================================================== */
