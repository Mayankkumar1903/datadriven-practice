select ad_campaign , 
sum(clicked) as total_clicks ,
max(revenue) as max_impressions_revenue
from ad_impressions 
group by ad_campaign 
having total_clicks >= 1
order by total_clicks desc;
