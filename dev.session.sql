DESCRIBE raw.jobs.raw_job_postings;

SELECT COUNT(*) AS row_count, 'job_skills' AS view_name FROM dev.staging.stg_job_skills
UNION ALL
SELECT COUNT(*), 'job_postings' FROM dev.staging.stg_job_postings
UNION ALL
SELECT COUNT(*), 'postings_w_skill' FROM dev.intermediate.int_skill_observations
UNION ALL
SELECT COUNT(*), 'fct_job_postings' FROM dev.marts.fct_job_postings
UNION ALL
SELECT COUNT(DISTINCT job_id), 'unique_jobs' FROM dev.marts.fct_job_postings
UNION ALL
SELECT COUNT(*), 'dim_company' FROM dev.marts.dim_company
UNION ALL
SELECT COUNT(*), 'dim_skill' FROM dev.marts.dim_skill
UNION ALL
SELECT COUNT(*), 'bridge_job_skills' FROM dev.marts.bridge_job_skills;

SELECT column_name, comment
FROM dev.information_schema.columns;

SELECT 
    job_salary,
    salary_min,
    salary_max,
    salary_period,
    salary_currency,
    salary_avg
FROM dev.staging.stg_job_postings
WHERE job_salary IS NOT NULL;

SELECT 
    job_id,
    search_term,
    job_title,
    salary_min,
    salary_max,
    salary_period,
    salary_currency
FROM dev.staging.stg_job_postings
WHERE salary_period = 'year'
    AND COALESCE(salary_max, salary_min) >= 1000000
    AND salary_currency = 'USD'

SELECT
    company_name,
    COUNT(DISTINCT job_id) AS jobs_changed
FROM 
    dev.snapshots.job_postings_snapshot
WHERE dbt_valid_to IS NOT NULL
GROUP BY company_name
ORDER BY jobs_changed DESC

SELECT
    operation,
    operationmetrics['numOutputRows'] AS row_written,
    operationmetrics['numSourceRows'] AS rows_merged_in,
    operationmetrics['numTargetRowsUpdated'] AS rows_updated,
    operationmetrics['numTargetRowsInserted'] AS rows_inserted
FROM (DESCRIBE HISTORY dev.marts.fct_job_postings)
WHERE operation IN ('CREATE OR REPLACE TABLE AS SELECT', 'MERGE')
ORDER BY version DESC