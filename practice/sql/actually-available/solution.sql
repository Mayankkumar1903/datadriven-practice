select count(product_id) as in_stock_count
from products 
where in_stock is true
