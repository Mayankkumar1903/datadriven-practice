select p.product_name , 
      coalesce(sum(t.total_amount),0) as total_revenue
from products as p
join transactions as t 
on p.product_id = t.product_id
where t.total_amount is not null
group by 
  p.product_id
,p.product_name 
order by total_revenue desc
limit 5;
