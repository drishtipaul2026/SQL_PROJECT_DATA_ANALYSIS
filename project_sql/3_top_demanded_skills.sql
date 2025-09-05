/*
question: what are the most in demand skills for data analysts
-join job postings to inner join table similar to query 2
-identify the top 5 in demand skills for a data analysts
-focus on all job postings
-why? retrieves the top 5 skills with highest demand in the job market
providing insights into the most valuable skills for job seekers.
*/

SELECT
    skills,
    count(skills_job_dim.job_id) as demand_count
from job_postings_fact
INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' and job_work_from_home = True
group BY
    skills
order BY
    demand_count DESC

