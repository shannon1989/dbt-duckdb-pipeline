{{ config(materialized='view') }}
-- materialized='ephemeral': not materialize this model but will use it as a CTE in other models
select
	job_id,
	job_title,
	company_name,
	job_location,
	job_via,
	job_schedule_type,
	job_work_from_home,
	search_date,
	search_term,
from {{ source('raw', 'job_postings') }}
where error is null