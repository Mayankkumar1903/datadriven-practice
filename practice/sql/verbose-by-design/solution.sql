with cleaned_path as (
  select distinct endpoint , 
  trim(endpoint,'/') as trimmed_path 
  from api_calls 
  where endpoint is not null
)
  
select endpoint , length(trimmed_path) as trimmed_len ,
case when trimmed_path = '' then 0
else length(trimmed_path)-length(replace(trimmed_path,'/',''))+1
end as word_count
from cleaned_path 
order by endpoint asc;
