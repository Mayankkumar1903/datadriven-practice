select product_name , price
from products 
where rating>=4.0 and 
 lower(category) = 'electronics' and
in_stock is true 
order by price asc
