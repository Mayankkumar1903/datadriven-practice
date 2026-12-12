with min_max as (
  select min(latency) as min_latency , 
        max(latency) as max_latency 
  from api_calls
  where latency is not null
)
  select nm.min_latency , nm.max_latency ,
  coalesce(sum(a.latency),0) as sum_between
  from api_calls a cross join 
  min_max nm 
  where a.latency > nm.min_latency and 
        a.latency < nm.max_latency 
  group by 
    nm.min_latency ,
    nm.max_latency ;
