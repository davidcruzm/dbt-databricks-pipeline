DESCRIBE raw.jobs.raw_job_postings;

SELECT COUNT(*) AS row_count, 'job_skills' AS view_name FROM dev.default_staging.stg_job_skills
UNION ALL
SELECT COUNT(*), 'job_postings' FROM dev.default_staging.stg_job_postings;

SELECT column_name, comment
FROM dev.information_schema.columns