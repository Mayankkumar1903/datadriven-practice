select test_name , count(distinct(user_id)) as unique_participants
from ab_results
group by test_name 
order by unique_participants desc , test_name asc
limit 1;
