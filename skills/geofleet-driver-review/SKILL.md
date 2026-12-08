---
name: geofleet-driver-review
description: Review driver performance in GeoFleet — leaderboard by success or on-time rate, attendance, current trips and locations. Use when the user asks for top or bottom drivers, a driver's performance, who checked in, or where a driver is.
---

# Driver performance review

Read-only review of drivers from GeoFleet.

## Steps

1. **Ranking**: `driver_leaderboard` with `sort_by` one of `success_rate`, `on_time_rate`, `delivered`, `total`, `avg_delivery_mins`. Keep `min_orders` (default 5) so one-order drivers don't top the list; mention it.
2. **One driver**: `driver_attendance_today` by name for check-in, breaks and status; `list_trips` with `driver_name` for their trips; `get_trip_details` for one trip's stops.
3. **Who's working**: `list_drivers` with `is_present: true`, or `trip_status` for drivers on a trip or free.
4. **Where**: `get_driver_locations` for live positions.

## Write-up

- Be fair: show the order counts behind every rate, and the period covered (default last 30 days).
- Don't speculate about reasons for a driver's numbers; point to failure reasons or SLA reports if the user wants causes.
- Treat driver data as personal: share only what the user asked for.
