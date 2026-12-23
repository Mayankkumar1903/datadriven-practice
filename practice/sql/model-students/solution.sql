select model_id , mdl_name , accuracy 
from ml_models
order by accuracy desc , model_id asc
limit 10
