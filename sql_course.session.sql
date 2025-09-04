CREATE table january_jobs AS
SELECT *
FROM job_postings_fact
where extract(month from job_posted_date)=1;


CREATE table February_jobs AS
SELECT *
FROM job_postings_fact
where extract(month from job_posted_date)=2;


CREATE table March_jobs AS
SELECT *
FROM job_postings_fact
where extract(month from job_posted_date)=3;
