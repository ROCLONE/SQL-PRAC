SELECT * 
FROM (
    SELECT * 
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1) AS january_jobs;

WITH january_jobs AS (
    SELECT * 
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1 
)
SELECT *
FROM january_jobs;


SELECT 
    company_id,
    name AS company_name
FROM 
    company_dim
WHERE company_id IN (
    SELECT 
        company_id
    FROM
        job_postings_fact
    WHERE 
        job_no_degree_mention = true
    ORDER BY 
        company_id
);




WITH company_job_count AS (
    SELECT 
        company_id,
        COUNT(*) AS total_jobs
    FROM 
        job_postings_fact
    GROUP BY 
        company_id
)

SELECT 
    company_dim.name AS company_name,
    company_job_count.total_jobs
FROM 
    company_dim
LEFT JOIN company_job_count ON company_dim.company_id = company_job_count.company_id
ORDER by 
    total_jobs DESC;

    
select * from skills_dim limit 5 ;
select * from skills_job_dim limit 5 ;
SELECT * from job_postings_fact limit 5;
SELECT * from company_dim limit 5 ;



WITH top_skills AS (
    SELECT 
        skill_id,
        COUNT(*) AS skill_count
    FROM 
        skills_job_dim
    GROUP BY 
        skill_id
    ORDER BY 
        skill_count DESC
    LIMIT 5
)

SELECT 
    skills.skill_id,
    skills.skills,
    top_skills.skill_count
FROM 
    skills_dim AS skills
INNER JOIN top_skills 
    ON skills.skill_id = top_skills.skill_id;






WITH company_job_count AS (
    SELECT
        company_id,
        COUNT(*) AS job_count
    FROM
        job_postings_fact
    GROUP BY
        company_id
)

SELECT
    company_dim.company_id,
    company_dim.name AS company_name,
    CASE
        WHEN company_job_count.job_count < 10 THEN 'Small'
        WHEN company_job_count.job_count BETWEEN 10 AND 50 THEN 'Medium'
        ELSE 'Large'
    END AS size_category
FROM
    company_dim
LEFT JOIN company_job_count
    ON company_dim.company_id = company_job_count.company_id;
    

WITH job_skill_count AS (
    SELECT
        skill_id,
        COUNT(*) AS job_count
    FROM
        skills_job_dim
    INNER JOIN job_postings_fact
        ON job_postings_fact.job_id = skills_job_dim.job_id
    WHERE 
        job_postings_fact.job_work_from_home = true
    GROUP BY
        skill_id
)
SELECT 
    skills_dim.skills,
    job_skill_count.job_count,
    skills_dim.skill_id
FROM skills_dim
    INNER JOIN job_skill_count
        ON job_skill_count.skill_id = skills_dim.skill_id
ORDER BY 
    job_count DESC
LIMIT 5;
    

    
 
