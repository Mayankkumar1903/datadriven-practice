select * from employee_metrics 
where (metric_value >= 60 or metric_value <=30)
and lower(department) = 'engineering'
order by metric_value
