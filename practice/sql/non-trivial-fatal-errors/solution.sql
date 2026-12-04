with categorized as (
 select err_id,message,svc_name,severity,
  case
     when length(message)<30 then 'short'
     when length(message)<=31 then 'mid'
     else 'long'
    end as length_category
 from err_tracks
)
 
 select err_id,message,svc_name ,length_category from 
 categorized
where length_category != 'short'
and lower(severity) = 'fatal'
