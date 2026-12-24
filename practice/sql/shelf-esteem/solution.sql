select category , min(price) as min_price , avg(rating) as avg_rating 
from products 
where in_stock is true
group by category 
having avg_rating >= 3
