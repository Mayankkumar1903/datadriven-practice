select svc_name , max(count) as max_error_count
from err_tracks
where svc_name is not null
and date(first_at)>='2026-01-01'
and date(first_at)<='2026-06-30'
group by svc_name 
order by max_error_count desc;
