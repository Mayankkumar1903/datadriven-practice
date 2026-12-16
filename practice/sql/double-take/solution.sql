with dup_tables as (
  select tbl_name , col_name , count(check_id) as duplicate_count 
  from dq_checks 
  where tbl_name is not null and col_name is not null
  group by tbl_name , col_name 
)
select tbl_name , col_name , duplicate_count ,
rank() over(order by duplicate_count desc) as dup_rank , 
round(
  (duplicate_count*100.0)/nullif(sum(duplicate_count)over () ,0),2
)as pct_of_dups
from dup_tables 
group by tbl_name , col_name
