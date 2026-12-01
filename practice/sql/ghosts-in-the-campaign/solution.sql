select impression_id , ad.user_id , ad_campaign,
impression_time,clicked , revenue , username , email , signup_date,
account_status,age_bucket 
from ad_impressions ad 
left join users u 
on ad.user_id = u.user_id 
where ad_campaign = 'HOLIDAY_PROMO'
order by impression_time asc
