select 
  rank() over (order by coalesce(sum(value),0)desc) as rnk,
  variant , user_id , 
  coalesce(sum(value),0) as total_value
from ab_results
where test_name = 'onboarding_v3'
and user_id is not null
group by variant , user_id 
order by rnk asc , user_id asc
limit 10;
