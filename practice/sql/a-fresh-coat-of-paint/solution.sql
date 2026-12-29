select distinct lower(page_url) , count(view_id) as view_count
from page_views
group by lower(page_url)
order by view_count desc;
