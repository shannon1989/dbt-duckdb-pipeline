select 
    job_location, 
    count(*) as postings
from {{ ref('job_postings') }} where job_location like '%Germany%'
group by job_location order by postings desc
limit 5