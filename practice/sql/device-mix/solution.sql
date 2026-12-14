select device_type , os_name , count(device_id) as device_count
from devices 
where browser is not null
group by device_type , os_name 
having device_count >= 3;
