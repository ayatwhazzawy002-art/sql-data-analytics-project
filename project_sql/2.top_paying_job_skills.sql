/*
Question: What skills are required for the top-paying data analyst jobs?
- Use the top 10 highest-paying Data Analyst jobs from first query
- Add the specific skills required for these roles
- Why? It provides a detailed look at which high-paying jobs demand certain skills,
  helping job seekers understand which skills to develop that align with top salaries
*/

WITH top_paying_jobs AS(
SELECT
    job_id,
    job_title,
    salary_year_avg,
  NAME AS COMPANY_NAME
FROM
    job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE job_title LIKE '%Data analyst%' 
    AND salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
    LIMIT 10
)
SELECT 
top_paying_jobs.*,
skills
from 
top_paying_jobs
inner JOIN skills_job_dim ON TOP_PAYING_JOBS.job_id = SKILLS_JOB_DIM.job_id
INNER JOIN skills_dim ON SKILLS_JOB_DIM.skill_id = SKILLS_DIM.skill_id
order by salary_year_avg desc;

Here's the breakdown of the most demanded skills for data analysts in 2023, based on job postings:

SQL is leading with a bold count of 8.
Python follows closely with a bold count of 7.
Tableau is also highly sought after, with a bold count of 6.
Other skills like R, Snowflake, Pandas, and Excel show varying degrees of demand. */








[
  {
    "job_id": 176000,
    "job_title": "Data analyst",
    "salary_year_avg": "130000.0",
    "company_name": "Michael Page",
    "skills": "sql"
  },
  {
    "job_id": 176000,
    "job_title": "Data analyst",
    "salary_year_avg": "130000.0",
    "company_name": "Michael Page",
    "skills": "python"
  },
  {
    "job_id": 176000,
    "job_title": "Data analyst",
    "salary_year_avg": "130000.0",
    "company_name": "Michael Page",
    "skills": "pandas"
  },
  {
    "job_id": 176000,
    "job_title": "Data analyst",
    "salary_year_avg": "130000.0",
    "company_name": "Michael Page",
    "skills": "numpy"
  },
  {
    "job_id": 176000,
    "job_title": "Data analyst",
    "salary_year_avg": "130000.0",
    "company_name": "Michael Page",
    "skills": "scikit-learn"
  },
  {
    "job_id": 176000,
    "job_title": "Data analyst",
    "salary_year_avg": "130000.0",
    "company_name": "Michael Page",
    "skills": "tableau"
  },
  {
    "job_id": 176000,
    "job_title": "Data analyst",
    "salary_year_avg": "130000.0",
    "company_name": "Michael Page",
    "skills": "power bi"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "sql"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "python"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "scala"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "java"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "aws"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "snowflake"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "gcp"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "spark"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "hadoop"
  },
  {
    "job_id": 1689570,
    "job_title": "Data analyst hybrid",
    "salary_year_avg": "121560.0",
    "company_name": "Citi",
    "skills": "flow"
  },
  {
    "job_id": 1287723,
    "job_title": "Data analyst security",
    "salary_year_avg": "119550.0",
    "company_name": "Booz Allen Hamilton",
    "skills": "python"
  },
  {
    "job_id": 1287723,
    "job_title": "Data analyst security",
    "salary_year_avg": "119550.0",
    "company_name": "Booz Allen Hamilton",
    "skills": "flow"
  },
  {
    "job_id": 86553,
    "job_title": "Data analyst (h/f) en CDI à Paris",
    "salary_year_avg": "111175.0",
    "company_name": "Sewan",
    "skills": "sql"
  },
  {
    "job_id": 86553,
    "job_title": "Data analyst (h/f) en CDI à Paris",
    "salary_year_avg": "111175.0",
    "company_name": "Sewan",
    "skills": "python"
  },
  {
    "job_id": 86553,
    "job_title": "Data analyst (h/f) en CDI à Paris",
    "salary_year_avg": "111175.0",
    "company_name": "Sewan",
    "skills": "vba"
  },
  {
    "job_id": 86553,
    "job_title": "Data analyst (h/f) en CDI à Paris",
    "salary_year_avg": "111175.0",
    "company_name": "Sewan",
    "skills": "php"
  },
  {
    "job_id": 86553,
    "job_title": "Data analyst (h/f) en CDI à Paris",
    "salary_year_avg": "111175.0",
    "company_name": "Sewan",
    "skills": "excel"
  },
  {
    "job_id": 1183340,
    "job_title": "Senior Threat Intelligence & Data analyst",
    "salary_year_avg": "111175.0",
    "company_name": "Armis Security",
    "skills": "python"
  },
  {
    "job_id": 1263819,
    "job_title": "Data analyst",
    "salary_year_avg": "105120.0",
    "company_name": "Lancesoft",
    "skills": "c"
  },
  {
    "job_id": 1263819,
    "job_title": "Data analyst",
    "salary_year_avg": "105120.0",
    "company_name": "Lancesoft",
    "skills": "tableau"
  }
]