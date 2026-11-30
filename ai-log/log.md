
# AI Log — How I used AI, and where it was wrong

Method: I write the question and a prediction, AI drafts or the query comes from a tutorial/AI draft,
I explain it, run it, validate it, and write the conclusion. Time saved was not measured.

| # | File | AI / source | What I checked | Issue found | Fix |
|---|---|---|---|---|---|
| 1 | Events vs users (31 Jan 2021) | AI draft | first_visit rows ≈ users (2,127 vs 2,126) | None | — |
| 2 | 02_traffic_trend.sql | Tutorial/AI draft | Ran it | Placeholder table `project.dataset` — never ran | Real GA4 table; validated |
| 3 | 03_marketing_channel.sql | Tutorial/AI draft | Meaning of traffic_source.source | Placeholder table; label "marketing_channel" hid that it is first touch; double comma added in my edit | Renamed `first_touch_source`; fixed comma |
| 4 | 04_device_analysis.sql | Tutorial/AI draft | Device users sum vs total | None; 4,208 IDs (1.56%) on 2+ device types | Note added |
| 5 | 05_landing_pages.sql | Tutorial/AI draft | Definition of landing page | Counted all page views, not landing pages; double backtick | Switched to session_start; homepage split across 3 URLs (159,196 sessions) |
| 6 | 06_geographic_analysis.sql | Tutorial/AI draft | Fair comparison | Volume only | Added revenue per user (Canada $1.62 highest) |
| 7 | 07_conversion_funnel.sql | Tutorial/AI draft | Funnel logic | Counts per step, not same users in order | Note added; built query 10 |
| 8 | 08_revenue_analysis.sql | Tutorial/AI draft | Label | Same first-touch label issue | Renamed; AOV $60–66 |
| 9 | 09_last_touch_attribution.sql | Claude | Totals = 5,692 purchases, $362,165 | None in SQL; result shows self-referral takes 60.1% | Documented as tracking issue |
| 10 | 10_sequential_funnel.sql | Claude | Prediction (purchasers fall) | Strict "first time only" rule — lower bound | In-order buyers 2,356–4,419 |

Note: "Queries 02 to 08 all used a placeholder table, project.dataset, which I replaced with the real GA4 table. Where I renamed a column, I also updated GROUP BY and ORDER BY to match."
