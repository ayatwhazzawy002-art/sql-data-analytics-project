/*
Answer: What are the most optimal skills to learn (aka it's in high demand and a high-paying skill)?
- Identify skills in high demand and associated with high average salaries for Data Analyst roles
- Concentrates on remote positions with specified salaries
- Why? Targets skills that offer job security (high demand) and financial benefits (high salaries),
  offering strategic insights for career development in data analysis
*/

WITH SKILLS_DEMAND AS (
SELECT
SKILLS_DIM.skill_id,
SKILLS_DIM.SKILLS,
COUNT(SKILLS_JOB_DIM.JOB_ID) AS DEMAND_COUNT
FROM JOB_POSTINGS_FACT
INNER JOIN skills_job_dim ON JOB_POSTINGS_FACT.job_id = SKILLS_JOB_DIM.job_id
INNER JOIN skills_dim ON SKILLS_JOB_DIM.skill_id = SKILLS_DIM.skill_id
WHERE job_title_short = 'Data Analyst' 
AND salary_year_avg IS NOT NULL 
AND job_work_from_home = TRUE
GROUP BY SKILLS_DIM.skill_id
), AVG_SALARY AS (
SELECT
SKILLS_JOB_DIM.skill_id,
ROUND(AVG(salary_year_avg),0) AS AVG_SALARY
FROM JOB_POSTINGS_FACT
INNER JOIN skills_job_dim ON JOB_POSTINGS_FACT.job_id = SKILLS_JOB_DIM.job_id
INNER JOIN skills_dim ON SKILLS_JOB_DIM.skill_id = SKILLS_DIM.skill_id
WHERE job_title_short = 'Data Analyst'
AND salary_year_avg IS NOT NULL 
AND job_work_from_home=TRUE
GROUP BY SKILLS_JOB_DIM.skill_id

)
SELECT 
SKILLS_DEMAND.SKILL_ID, 
SKILLS_DEMAND.SKILLS, 
DEMAND_COUNT,
AVG_SALARY
FROM SKILLS_DEMAND
INNER JOIN AVG_SALARY ON SKILLS_DEMAND.SKILL_ID = AVG_SALARY.SKILL_ID
WHERE DEMAND_COUNT>10
ORDER BY 
AVG_SALARY DESC,
DEMAND_COUNT DESC
LIMIT 25;