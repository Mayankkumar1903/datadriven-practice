SELECT *
FROM alert_events
WHERE (
        LOWER(severity) = 'high'
     OR LOWER(severity) = 'critical'
      )
  AND fired_at >= '2026-01-01 00:00:00'
  AND fired_at <  '2027-01-01 00:00:00';
