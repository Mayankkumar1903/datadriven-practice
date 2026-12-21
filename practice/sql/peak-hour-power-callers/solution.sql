select user_id , count(*) as call_count
from 
  api_calls
where extract(hour from call_time)>=15
and extract(hour from call_time)<18
group by user_id 
having count(*)>=3
order by call_count desc, user_id asc;
