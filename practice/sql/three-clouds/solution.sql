select amount from 
cloud_costs where 
lower(provider) = 'gcp' or lower(provider) = 'azure'
order by amount asc;
