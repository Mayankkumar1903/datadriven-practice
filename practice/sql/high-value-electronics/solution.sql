select product_name , price 
from products 
WHERE category = 'Electronics'
  AND in_stock = TRUE
order by price desc
limit 5;
