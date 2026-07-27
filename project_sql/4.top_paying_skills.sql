/*
Answer: What are the top skills based on salary?
- Look at the average salary associated with each skill for Data Analyst positions
- Focuses on roles with specified salaries, regardless of location
- Why? It reveals how different skills impact salary levels for Data Analysts and
  helps identify the most financially rewarding skills to acquire or improve
*/

SELECT
SKILLS,
ROUND(AVG(salary_year_avg),0) AS AVG_SALARY
FROM JOB_POSTINGS_FACT
INNER JOIN skills_job_dim ON JOB_POSTINGS_FACT.job_id = SKILLS_JOB_DIM.job_id
INNER JOIN skills_dim ON SKILLS_JOB_DIM.skill_id = SKILLS_DIM.skill_id
WHERE job_title_short = 'Data Analyst'
AND salary_year_avg IS NOT NULL 
AND job_work_from_home=TRUE
GROUP BY skills
ORDER BY AVG_SALARY DESC
LIMIT 25;

/* Here's a breakdown of the highest-paying skills for Data AnalystS
Big Data & Analytics: PySpark, Pandas, NumPy, and Scikit-learn 
Cloud & Data Platforms: Expertise in Databricks, GCP, 
Airflow, and Elasticsearch.
Software Development &Technical Skills: Knowledge of GitLab,
 PostgreSQL, Scala, Linux, and Kubernetes.
*/