SELECT 
    COUNT(job_id) AS number_of_jobs,
    CASE
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York, NY' THEN 'Local'
        ELSE 'Onsite'
    END AS location_category
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst'
GROUP BY 
    location_category

SELECT *FROM job_postings_fact;




SELECT 
    COUNT(job_id) AS number_of_jobs,
    CASE
        WHEN salary_year_avg < 100000 THEN 'low'
        WHEN salary_year_avg BETWEEN 100000 AND 150000 THEN 'standerd'
        ELSE 'high'
    END AS job_salary
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst'
GROUP BY 
    job_salary;
