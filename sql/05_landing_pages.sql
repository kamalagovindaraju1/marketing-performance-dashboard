/*
===============================================================================
Top Landing Pages

"The homepage is the top landing page with 159,196 sessions. 
It appears as three rows because of different web addresses, so they've been added together." 
===============================================================================
*/

SELECT

    page_location,

    COUNT(*) AS session,

    COUNT(DISTINCT user_pseudo_id) AS users

FROM

(
SELECT

    user_pseudo_id,

    (SELECT value.string_value
     FROM UNNEST(event_params)
     WHERE key='page_location') AS page_location

FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE event_name='session_start'

)

GROUP BY page_location

ORDER BY session DESC

LIMIT 10;
