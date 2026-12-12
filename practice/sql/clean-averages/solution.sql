select category , count(product_id) as rated_products , 
round(avg(rating),1) as avg_rating 
from products 
where rating is not null
group by category 
having rated_products>=3
