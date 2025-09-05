/*what are the top paying skills based on salary
-look at the average salary associated with each skill for data analyst position
-focuses on roles with specified salaries regardless of location
-why? it reveals how different skills impact salry levels for data analyst and helps identify the most financially rewarding skills to accquire or improve
*/

-
SELECT
    skills,
    round(AVG(salary_year_avg),0) as avg_salary
from job_postings_fact
INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' and salary_year_avg is not null
group BY
    skills
order BY
    avg_salary DESC
limit 25