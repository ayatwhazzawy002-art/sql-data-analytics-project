/*
Question: What are the most in-demand skills for data analysts?
- Join job postings to inner join table similar to query 2
- Identify the top 5 in-demand skills for a data analyst.
- Focus on all job postings.
- Why? Retrieves the top 5 skills with the highest demand in the job market,
  providing insights into the most valuable skills for job seekers.
*/

SELECT
SKILLS,
COUNT(SKILLS_JOB_DIM.JOB_ID) AS DEMAND_COUNT
FROM JOB_POSTINGS_FACT
INNER JOIN skills_job_dim ON JOB_POSTINGS_FACT.job_id = SKILLS_JOB_DIM.job_id
INNER JOIN skills_dim ON SKILLS_JOB_DIM.skill_id = SKILLS_DIM.skill_id
WHERE job_title_short = 'Data Analyst' 
AND job_work_from_home = TRUE
GROUP BY skills
ORDER BY DEMAND_COUNT DESC
LIMIT 10;

