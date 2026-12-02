select product_id , substring(product_name,1,3) as
name_prefix
from products
order by product_id asc
