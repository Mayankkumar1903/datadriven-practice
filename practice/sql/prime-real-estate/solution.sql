select device_type , count(*) as chrome_users
from devices
where lower(trim(browser)) = 'chrome'
and device_type is not null
group by device_type
having chrome_users >= 6
