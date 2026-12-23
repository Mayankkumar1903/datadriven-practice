SELECT
    CAST(us.session_start AS DATE) AS session_date,
    COUNT(DISTINCT us.user_id) AS user_count
FROM user_sessions us
INNER JOIN devices d
    ON us.device_id = d.device_id
WHERE d.device_type IN ('desktop', 'tablet', 'smart_tv')
  AND us.user_id IS NOT NULL
GROUP BY
    CAST(us.session_start AS DATE)
ORDER BY
    session_date ASC;
