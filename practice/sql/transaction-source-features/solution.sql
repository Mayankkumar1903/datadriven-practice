select distinct feat_name 
from ml_features 
where lower(source) = 'user_sessions'
and avg_val is null
group by feat_name 
order by feat_name asc;
