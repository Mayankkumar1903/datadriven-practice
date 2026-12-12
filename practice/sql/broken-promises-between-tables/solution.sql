SELECT
    COUNT(*) AS fail_count
FROM dq_checks
WHERE LOWER(TRIM(rule)) IN ('not null', 'not_null', 'not-null')
  AND passed = FALSE;
