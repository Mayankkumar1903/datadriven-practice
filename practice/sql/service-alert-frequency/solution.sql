select svc_name , count(alert_id) as occurence_count,
dense_rank() over( order by count(alert_id) desc) as rnk
from alert_events 
group by svc_name 
order by occurence_count desc ,svc_name asc;
