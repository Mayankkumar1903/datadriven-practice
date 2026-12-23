select repo_name , 
sum(case when status = 'success' then 1 else 0 end) as success_count,
sum(case when status = 'failure' then 1 else 0 end) as failure_count,
avg(dur_secs) as avg_duration
from ci_builds
group by repo_name
