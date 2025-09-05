/*
what are the most optimal skills to learn
-identify skills in high demand and associated with high average salries for data analyst roles
-concentrates on remote positions with specified salries
-why?targets skills that offer job security and financial benefits
offering strategic insights for career development in data anaalysis
*/
with skills_demand as (
    SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    count(skills_job_dim.job_id) as demand_count
    from job_postings_fact
    INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' and salary_year_avg is not null
    group BY
        skills_dim.skill_id
   ), average_salary as (
    SELECT
        skills_job_dim.skill_id,
        round(AVG(salary_year_avg),0) as avg_salary
    from job_postings_fact
    INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' and salary_year_avg is not null
    group BY
        skills_job_dim.skill_id
    )
    SELECT
        skills_demand.skill_id,
        skills_demand.skills,
        demand_count,
        avg_salary
    from
        skills_demand
    inner join average_salary on skills_demand.skill_id = average_salary.skill_id
    WHERE
        demand_count>10
    order BY
        avg_salary DESC,
        demand_count DESC
    
/* 2nd method */

    select
        skills_dim.skill_id,
        skills_dim.skills,
        count(skills_job_dim.job_id) as demand_count,
        round(avg(job_postings_fact.salary_year_avg),0) as avg_salary
    from job_postings_fact
    INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
    where
        job_title_short = 'Data Analyst'
        and salary_year_avg is not null
        and job_work_from_home = True
    group by
        skills_dim.skill_id
    having
        count(skills_job_dim.job_id)>10
    order by
        avg_salary DESC,
        demand_count DESC
    limit 25;