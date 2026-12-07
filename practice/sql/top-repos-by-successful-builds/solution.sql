select repo_name , count(status) as success_count
from ci_builds
where status = 'success'
group by repo_name 
order by success_count desc;
