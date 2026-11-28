/*
===============================================================================
Project      : Marketing Performance Dashboard
Author       : Kamala Govindaraju
Database     : Google BigQuery (GA4 Export)

Purpose:
Evaluate the effectiveness of different marketing channels
in driving website traffic and conversions.

Business Question:
Which acquisition channels generate the highest number of
users, sessions, and purchases?

Note: traffic_source.source is the user's FIRST acquisition source.
All later sessions and purchases are credited to it (first-touch view).
===============================================================================
*/

SELECT

    traffic_source.source AS first_touch_source,

    COUNT(DISTINCT user_pseudo_id) AS total_users,

    COUNTIF(event_name = 'session_start') AS sessions,

    COUNTIF(event_name = 'purchase') AS purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
   first_touch_source

ORDER BY
    revenue DESC;
