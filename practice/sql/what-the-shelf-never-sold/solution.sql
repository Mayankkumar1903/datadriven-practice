select p.product_id,p.product_name ,
(
  case when round(sum(total_amount),2) > 0 then round(sum(total_amount),2)
  else 0 end
) as total_revenue
from products p left join transactions t
on p.product_id = t.product_id
group by p.product_id 
order by p.product_id asc;
