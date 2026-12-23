select date(session_start) as day, count(distinct user_id) as dau
from user_sessions 
group by date(session_start)
order by day asc
