select job_name , sum(rows_done) as total_rows ,
CASE
        WHEN sum(rows_done) >= 700000000 THEN 'Outstanding'
        WHEN sum(rows_done) >= 350000000 THEN 'Satisfactory'
        WHEN sum(rows_done) >= 200000000 THEN 'Unsatisfactory'
        ELSE 'Poor'
    END AS tier
from 
  batch_jobs 
group by job_name
