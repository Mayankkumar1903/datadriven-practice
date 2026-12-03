select region , status , count(order_id) as order_count
from orders 
where region is not null and status is not null
group by region,status
having order_count>=3
order by order_count desc
