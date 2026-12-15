select repo_name , author 
from 
code_reviews 
where comments is not null
order by comments desc , review_id asc
limit 3;
