select u.username , sum(ad.revenue) as total_revenue
from users u  join ad_impressions ad 
on u.user_id = ad.user_id
where ad.clicked = TRUE
group by ad.user_id 
having count(ad.user_id)>=1
order by total_revenue desc
