select date(start_at) as run_date
from data_pipes 
where date(start_at)<'2026-05-01'
group by date(start_at)
having count(pipe_id)>=1;
