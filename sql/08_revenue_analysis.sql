/*
===============================================================================
Revenue by first_touch_source
 Average order value is similar across first-touch sources, $60 to $66, so channels differ mainly in how many buyers they bring, not in order size. The store's own domain, highest at $66.36, is likely a self-referral, not a real channel.
===============================================================================
*/

SELECT

    traffic_source.source AS first_touch_source,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue,

    COUNTIF(event_name='purchase') AS purchases,

    ROUND(
        SAFE_DIVIDE(
            SUM(ecommerce.purchase_revenue),
            COUNTIF(event_name='purchase')
        ),
        2
    ) AS average_order_value

FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY first_touch_source

ORDER BY revenue DESC;
