select distinct u.username from 
users u 
where exists(
  select 1 from transactions t where t.user_id = u.user_id
)
and exists(
  select 1 from user_sessions us where us.user_id = u.user_id
)
order by u.username asc;
