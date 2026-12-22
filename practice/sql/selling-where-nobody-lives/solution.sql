select region 
from orders
where lower(status) in ('shipped','completed')
and region is not null
and profit>1200
group by region
