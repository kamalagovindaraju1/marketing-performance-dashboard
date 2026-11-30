--Revenue by Last-Touch Source, compared with First-Touch
--Under last touch, 60.1% of revenue is credited to the store's own domain, a likely self-referral, while Google drops from $104,831 under first touch to $70,980. 
--Fixing self-referral tracking is needed before last-touch data can guide budget

WITH session_source AS (
  SELECT
    user_pseudo_id,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_id') AS session_id,
    MAX((SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'source')) AS session_source
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id, session_id
),
purchases AS (
  SELECT
    user_pseudo_id,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_id') AS session_id,
    ecommerce.purchase_revenue AS revenue
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  WHERE event_name = 'purchase'
)
SELECT
  COALESCE(s.session_source, '(not set)') AS last_touch_source,
  COUNT(*) AS purchases,
  ROUND(SUM(p.revenue), 2) AS revenue
FROM purchases p
LEFT JOIN session_source s
  USING (user_pseudo_id, session_id)
GROUP BY last_touch_source
ORDER BY revenue DESC;
