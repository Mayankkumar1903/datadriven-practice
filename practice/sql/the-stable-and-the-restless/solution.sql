select status , 
count(pod_id) as pod_count
from k8s_pods
where restarts = 0
group by status
order by pod_count desc;
