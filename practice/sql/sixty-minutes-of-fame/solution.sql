SELECT
    creator_id,
    AVG(duration_seconds) AS avg_duration_seconds
FROM content_items
GROUP BY creator_id
HAVING SUM(duration_seconds) >= 3600
ORDER BY avg_duration_seconds DESC;
