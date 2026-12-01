select region , count(node_id) as node_count
from infra_nodes
group by region 
having node_count = 40
order by node_count
