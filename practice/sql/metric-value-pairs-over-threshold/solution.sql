select 
 em1.metric_value as metric_value_1 ,
 em2.metric_value as metric_value_2
from employee_metrics  em1  join employee_metrics em2 
on em1.metric_id <> em2.metric_id
and em2.metric_value > em1.metric_value
where
  em1.metric_value is not null and 
em2.metric_value is not null and 
 (em2.metric_value * em1.metric_value) > 11
order by 
  em1.metric_value asc,
  em2.metric_value asc;
