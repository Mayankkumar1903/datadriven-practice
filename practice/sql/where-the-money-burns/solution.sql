with avg_cost as (
  select svc_name , amount , avg(amount) over() as total_avg
  from cloud_costs
  
)
select svc_name from 
avg_cost 
group by svc_name 
having avg(amount) > total_avg
