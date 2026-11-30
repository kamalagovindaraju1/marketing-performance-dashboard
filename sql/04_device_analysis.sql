/*
===============================================================================
Device Category Analysis

Business Question:
Which device types bring the most users, sessions, purchases and revenue?

Note: Device user counts sum to 274,362, versus 270,154 unique users overall.
4,208 IDs (1.56%) appear under more than one device type, so device totals
slightly overcount users. The difference is small, so the split is reliable.
===============================================================================
*/

SELECT

    device.category AS device_type,

    COUNT(DISTINCT user_pseudo_id) AS users,

    COUNTIF(event_name='session_start') AS sessions,

    COUNTIF(event_name='purchase') AS purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue

FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY device_type

ORDER BY users DESC;
