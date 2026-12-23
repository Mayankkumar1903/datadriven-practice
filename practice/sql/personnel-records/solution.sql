select department , metric_name, max(metric_value)
from employee_metrics
group by department , metric_name
order by department asc;
