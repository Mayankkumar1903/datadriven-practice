select region , count(order_id) as order_count , sum(profit) as total_profit
from orders 
where region is not null
group by region 
having avg(profit)>740;
