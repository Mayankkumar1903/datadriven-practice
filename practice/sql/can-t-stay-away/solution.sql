with sessions as (
    select user_id , count(*) as total_sessions
    from user_sessions
    group by user_id
)

select user_id , total_sessions
from sessions
where total_sessions > (
      select avg(total_sessions) from sessions
  )
order by total_sessions desc ,user_id asc
