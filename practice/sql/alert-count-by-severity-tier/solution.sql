select case
  when ack_by is not null then ack_by
  else 'unassigned' end
   as responder ,
count(alert_id) as alert_count
from alert_events 
group by ack_by 
order by responder asc;
