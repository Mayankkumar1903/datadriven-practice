with ranked_events as (
  select user_id , event_name , 
  row_number() over (
      partition by user_id 
      order by event_ts asc , delivery_id asc
    ) as rn 
   from app_event_deliveries 
   where user_id is not null 
   and event_ts is not null
)

select user_id , event_name as first_event 
from ranked_events 
where rn = 1
order by user_id asc;
