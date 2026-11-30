--Sequential Funnel
--Requiring steps in order cuts purchasers from 4,419 to 2,356.
--Many users begin checkout before any recorded add to cart, which points to tracking gaps. 
--The true in-order figure lies between these two numbers.


WITH firsts AS (
  SELECT
    user_pseudo_id,
    MIN(IF(event_name = 'view_item', event_timestamp, NULL)) AS t_view,
    MIN(IF(event_name = 'add_to_cart', event_timestamp, NULL)) AS t_cart,
    MIN(IF(event_name = 'begin_checkout', event_timestamp, NULL)) AS t_checkout,
    MIN(IF(event_name = 'purchase', event_timestamp, NULL)) AS t_purchase
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT
  COUNTIF(t_view IS NOT NULL) AS viewed_item,
  COUNTIF(t_cart > t_view) AS added_to_cart,
  COUNTIF(t_cart > t_view AND t_checkout > t_cart) AS began_checkout,
  COUNTIF(t_cart > t_view AND t_checkout > t_cart AND t_purchase > t_checkout) AS purchased
FROM firsts;
