\copy company_dim
FROM 'C:\Users\ZBOOK\Downloads\all_folders (1)\csv_files\company_dim.csv'
DELIMITER','
CSV HEADER;

\copy skills_dim
FROM 'C:\Users\ZBOOK\Downloads\all_folders (1)\csv_files\skills_dim.csv'
DELIMITER ','
CSV HEADER;

\copy job_postings_fact
FROM 'C:\Users\ZBOOK\Downloads\all_folders (1)\csv_files\job_postings_fact.csv'
DELIMITER ','
CSV HEADER;

\copy skills_job_dim
FROM 'C:\Users\ZBOOK\Downloads\all_folders (1)\csv_files\skills_job_dim.csv'
DELIMITER ','
CSV HEADER;