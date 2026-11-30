/*
===============================================================================
Geographic Performance

The US leads on volume, with $160,573 in revenue.

Canada earns the most per user, at $1.62, with Spain second at $1.52.
===============================================================================
*/

SELECT

    geo.country,

    COUNT(DISTINCT user_pseudo_id) AS users,

    COUNTIF(event_name='purchase') AS purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue,
    ROUND(SAFE_DIVIDE(SUM(ecommerce.purchase_revenue), 
    
    COUNT(DISTINCT user_pseudo_id)), 2) AS revenue_per_user,

FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY geo.country

ORDER BY revenue DESC;
