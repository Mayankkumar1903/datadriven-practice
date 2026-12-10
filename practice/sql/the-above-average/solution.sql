with avg_price_tbl as (
    select product_name , category , price,
    avg(price) over(partition by category) as avg_price_category 
    from products
)
   
   select product_name , category , price , avg_price_category 
   from avg_price_tbl 
   where price > avg_price_category
