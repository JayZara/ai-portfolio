-- Q1: Which 10 skills show up most in Data Analyst ads?
SELECT
    skills_dim.skills,
    COUNT(job_postings_fact.job_id) AS Number_of_job_ads
FROM
    job_postings_fact
LEFT JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
LEFT JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_postings_fact.job_title_short = 'Data Analyst'
GROUP BY
    skills_dim.skills
ORDER BY
    Number_of_job_ads DESC
LIMIT 10;

-- Q2: Which job title has the highest average salary?
SELECT
    job_title_short AS title,
    AVG(salary_year_avg) AS average_salary
FROM
    job_postings_fact
GROUP BY
    title
ORDER BY
    average_salary DESC;

-- Q3: Which companies in Australia post entry-level data analyst jobs, and how many?
SELECT
    company_dim.name AS company_name,
    COUNT(company_dim.company_id) AS Number_of_ads_of_a_company
FROM
    job_postings_fact
LEFT JOIN
    company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE (job_postings_fact.job_location LIKE '%Australia%' AND
       job_title LIKE '%Data_Analyst%')
      AND
      (job_title LIKE '%Junior%' OR
       job_title LIKE '%Associate%' OR
       job_title LIKE '%Entry%')
GROUP BY
    company_name
ORDER BY
    Number_of_ads_of_a_company DESC;

-- Q4: How many Data Analyst jobs are fully remote, and do they pay more?
SELECT
    job_postings_fact.job_work_from_home,
    COUNT(job_postings_fact.job_work_from_home) AS number_of_jobs,
    AVG(job_postings_fact.salary_year_avg) AS Average_Yearly_Salary
FROM
    job_postings_fact
WHERE
    job_postings_fact.job_title_short = 'Data Analyst'
GROUP BY
    job_postings_fact.job_work_from_home;

-- Q5: Which 10 companies pay Data Analysts the most on average?
SELECT
    company_dim.name AS company_name,
    AVG(job_postings_fact.salary_year_avg) AS average_salary
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_postings_fact.job_title_short = 'Data Analyst'
GROUP BY
    company_dim.name
ORDER BY
    average_salary DESC
LIMIT 10;