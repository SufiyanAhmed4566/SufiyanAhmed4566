-- SQLite. Fictional sessions reaching checkout and completed orders.
WITH visits(month, device, sessions, orders) AS (
  VALUES ('01','Mobile',200,8), ('01','Desktop',800,80),
         ('02','Mobile',800,40), ('02','Desktop',200,22)
), baseline AS (
  SELECT device, 1.0 * sessions / SUM(sessions) OVER () AS weight
  FROM visits WHERE month = '01'
), rates AS (
  SELECT month, device, 100.0 * orders / sessions AS pct FROM visits
  UNION ALL
  SELECT month, 'All devices', 100.0 * SUM(orders) / SUM(sessions)
  FROM visits GROUP BY month
  UNION ALL
  SELECT month, 'January mix', SUM(weight * 100.0 * orders / sessions)
  FROM visits JOIN baseline USING (device) GROUP BY month
)
SELECT month, device, ROUND(pct, 2) AS conversion_pct
FROM rates ORDER BY month, device;
