---
name: geofleet-late-deliveries
description: Investigate late or failed deliveries in GeoFleet — SLA breaches, failure reasons, where failures cluster and which hubs are behind. Use when the user asks why deliveries are late or failing, about missed SLAs, RTO or cancellation reasons, or problem areas.
---

# Why are deliveries late or failing?

Answer with evidence from GeoFleet's reports. Everything is read-only.

## Steps

1. Agree the period. Without one, the reports cover the last 30 days; say so. Dates are `YYYY-MM-DD`.
2. **Late**: `sla_breach_analysis` for breach count, breach rate and average delay, per hub.
3. **Failed**: `order_failure_reasons` for the recorded reasons with counts and shares.
4. **Where**: `failure_heatmap` for the ~1 km map cells where failures cluster.
5. **Which hubs**: `hub_performance_report` for success and on-time rates per hub.
6. **Right now**: `late_delivery_risk` for orders in flight that are late or about to be.
7. To compare with an earlier period, use `compare_metric_over_period` with a KPI slug from `list_kpis`.

## Write-up

- Start with the one or two causes that explain most of the problem, with numbers.
- Then per-hub or per-area detail, then specific orders to look at now.
- Separate facts from suggestions. Suggestions are for the user to act on in GeoFleet; these tools can't change anything.
- If a report is empty, say so: it may mean no data for that period or hub.
