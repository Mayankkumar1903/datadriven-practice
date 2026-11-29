SELECT
    u.user_id,
    u.username,
    u.email,
    u.signup_date,
    u.account_status,
    u.age_bucket
FROM users u
LEFT JOIN user_sessions us
    ON u.user_id = us.user_id
   AND us.session_start >= '2026-03-01 00:00:00'
   AND us.session_start < '2026-04-01 00:00:00'
WHERE LOWER(u.account_status) = 'pending_verification'
  AND us.session_id IS NULL;
