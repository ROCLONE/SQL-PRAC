SELECT
    COUNT(job_id) AS job_posted_count,
    EXTRACT (MONTH FROM job_posted_date) AS month
FROM    
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst'
GROUP BY 
    month
ORDER BY 
    job_posted_count DESC;


SELECT *FROM company_dim
LIMIT 5;






SELECT
    job_schedule_type,
    AVG(salary_year_avg) AS avg_yearly_salary,
    AVG(salary_hour_avg) AS avg_hourly_salary
FROM
    job_postings_fact
WHERE
    job_posted_date > '2023-06-01'
GROUP BY
    job_schedule_type;






SELECT 
    EXTRACT(
        MONTH FROM 
        job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York'
    ) AS month,
    COUNT(*) AS job_count
FROM
    job_postings_fact
WHERE
    job_posted_date >= '2023-01-01'
    AND job_posted_date < '2024-01-01'
GROUP BY 
    month
ORDER BY 
    month;



SELECT
    company.company_id,
    company.name
FROM 
    job_postings_fact AS jobs
INNER JOIN company_dim as company
    ON jobs.company_id = company.company_id
WHERE 
    jobs.job_health_insurance = TRUE
    AND EXTRACT (QUARTER FROM job_posted_date) = 2 AND
    EXTRACT (YEAR FROM job_posted_date) = 2023
    GROUP BY company.company_id, company.name;



--JANUARY
CREATE TABLE january_jobs AS
    SELECT * 
    FROM job_postings_fact
    WHERE EXTRACT ( MONTH FROM job_posted_date) = 1;

--FEBRUARY
CREATE TABLE february_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

--MARCH
CREATE TABLE march_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 3;



