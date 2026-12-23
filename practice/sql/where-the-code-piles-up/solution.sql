select repo_name , sum(added) as total_added ,
rank() over (order by sum(added) desc) as commit_rank
from repo_commits 
group by repo_name 
order by total_added desc;
