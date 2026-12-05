select user_id , sum(total_amount) as total_revenue
from transactions 
where month(transaction_date) = '03'
and year(transaction_date) = '2026'
group by user_id
