with max_min as (
  select cost_id , amount , svc_name ,max(amount)  over() as max_amount 
  , min(amount) over() as min_amount 
  from cloud_costs
)

select cost_id , amount , svc_name , 
(case when amount = max_amount then 'Highest Cost'
     when amount = min_amount then 'Lowest Cost'
      end ) as cost_type
 from max_min
 where ((amount = max_amount) or (amount = min_amount))
 order by amount desc;
