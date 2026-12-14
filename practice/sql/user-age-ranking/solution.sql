select user_id , 
dense_rank() over (
    order by 
      case when age_bucket is null then -1
      else cast(split_part(replace(age_bucket,'+','-'),'-',1) as integer)  
      end desc
) 
as age_rank 
from users
