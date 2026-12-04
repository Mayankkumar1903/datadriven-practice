select age_bucket , count(user_id) as user_count
from users
where lower(account_status) = 'pending_verification'
and Year(signup_date) = '2025'
group by age_bucket 
having user_count>4
