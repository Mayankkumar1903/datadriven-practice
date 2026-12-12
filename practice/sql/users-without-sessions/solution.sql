select u.user_id , username , email 
from users u where not exists
(select 1 from user_sessions us where
 us.user_id = u.user_id)
