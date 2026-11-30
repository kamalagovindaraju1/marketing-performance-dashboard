# Marketing Performance Analysis — Google Merchandise Store (GA4)

**AI-assisted, human-verified analysis** of real GA4 e-commerce data in BigQuery SQL, with a Looker Studio dashboard.

## Business question
Where does the online store lose shoppers, which channels really drive revenue, and what should the marketing team test first?

![Dashboard preview — live GA4 Demo Account, Jun–Jul 2026](images/dashboard-preview.png)

[**Open the interactive Looker Studio dashboard**](https://datastudio.google.com/reporting/a4e52bc2-223f-4736-a768-97ffa9d0c3e7/page/rY73F)

## Data
- **SQL analysis:** Google's public GA4 sample, `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` — Google Merchandise Store, 1 Nov 2020 – 31 Jan 2021. Real but obfuscated.
- **Dashboard:** Looker Studio connected directly to the GA4 Demo Account (same store), 21 Jun – 18 Jul 2026. It is a separate data source and period, so its numbers will not match the SQL results.

## Key findings
| Area | Finding |
|---|---|
| Overview | 270,154 users, 354,970 sessions, 5,692 purchases, $362,165 revenue; engagement rate 67.18% |
| New vs returning | ~95% of users are new (257,462) — very few come back |
| Funnel (per step) | 77% leave before viewing a product; 80% of product viewers don't add to cart; 45.5% of checkouts end in purchase |
| Funnel (same users, in order) | In-order buyers fall from 4,419 to 2,356 under a strict rule — the true figure lies between the two |
| First-touch channels | Google leads with $104,831; 36.2% of revenue comes from obfuscated sources |
| Order value | Average order value is $60–66 across sources — channels differ in buyer volume, not basket size |
| Last-touch channels | The store's own domain receives 60.1% of revenue — a likely self-referral tracking issue |
| Devices | Desktop leads ($208,815); mobile second ($146,768); 1.56% of IDs appear on more than one device type |
| Landing pages | Homepage is the top entry point with 159,196 sessions, split across three URL versions |
| Geography | US leads on volume ($160,573); Canada earns most per user ($1.62), Spain second ($1.52) |

## Recommendations (hypotheses to test, not proven results)
1. **Retention:** only ~5% of users return. Capture emails on the first visit and test a welcome series, WhatsApp messages and a second-order discount or loyalty points against a control group.
2. **Homepage:** 77% leave before viewing a product. Check homepage loading speed and test showing best-sellers immediately.
3. **Product page:** 80% of product viewers don't add to cart. Test a best-seller badge, clear price and shipping cost, a free-shipping threshold and a limited discount on top products.
4. **Tracking first:** fix self-referrals in GA4 (list the store's own domains and payment gateway as unwanted referrals), then re-compare first- and last-touch before moving budget.

## Limitations
- **Obfuscated data:** 36.2% of revenue sits under `<Other>` or `(data deleted)`, so channel rankings are indicative only.
- **First vs last touch:** `traffic_source.source` is the user's first acquisition source; last-touch results are distorted by likely self-referral.
- **Cookie-based IDs:** a user ID is a browser/device, not a person, so returning users may be undercounted.
- **Funnel order:** the strict sequential funnel is a lower bound; tracking gaps likely exist.
- **Sample period:** three months of one store's data; findings are not general benchmarks.

## How I used AI — and where it was wrong
I wrote each business question and a prediction, used AI (Claude) or tutorial drafts for some queries, then explained, ran and validated every query myself. Issues I caught include placeholder table names that meant the queries had never run, a label that hid a first-touch field, a landing-page query that actually counted all page views, and a funnel that didn't follow the same users in order. Full details: [`ai-log/log.md`](ai-log/log.md). Time saved was not measured.

## Repository structure
- `sql/` — 10 queries (01–10), each with its business question and findings in the header
- `ai-log/` — AI usage and verification log
- `images/` — dashboard preview
- `docs/` — methodology

## Tools
Google BigQuery (SQL), GA4, Looker Studio, GitHub, Claude (AI-assisted drafting)

## Contact
LinkedIn: https://www.linkedin.com/in/kamalagovindaraju/
GitHub: https://github.com/kamalagovindaraju1
