with bounds as (
  select max(amount) as max_amount , min(amount) as min_amount
  from cloud_costs
  where amount is not null
)
  
select c.cost_id , c.amount , c.svc_name ,
case 
    when c.amount = b.max_amount then 'Highest Cost'
    when c.amount = b.min_amount then 'Lowest Cost'
end as cost_type
from cloud_costs c inner join 
bounds b 
on c.amount = b.max_amount or c.amount = b.min_amount
order by c.amount desc;
