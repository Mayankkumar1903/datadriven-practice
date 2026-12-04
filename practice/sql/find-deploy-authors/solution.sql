select distinct author from deploy_logs 
where lower(author) = 'alice' or 
lower(author) = 'bob'
