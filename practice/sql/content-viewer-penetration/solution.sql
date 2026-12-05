select
   round(
      100.0*sum(
        case when exists(
          select 1 from content_views cv where 
          cv.user_id = u.user_id
        ) then 1 else 0 end 
      )/count(*),2
  )as viewer_pct 
 from users u;
