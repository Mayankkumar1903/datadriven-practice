select user_id , ad_campaign 
from ad_impressions 
group by user_id 
having revenue = max(revenue)
