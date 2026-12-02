select d.os_name , avg(us.session_duration_sec) as avg_duration
from user_sessions us  join 
devices d on us.device_id = d.device_id
where lower(d.device_type) = 'mobile'
and us.session_duration_sec is not null
group by d.os_name
order by avg_duration desc
limit 1;
