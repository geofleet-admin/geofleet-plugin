---
name: geofleet-autopilot-review
description: Review GeoFleet Autopilot — which agents and workflows are running, what they proposed and why, and what is waiting for a person's approval. Use when the user asks about Autopilot, automation, agent proposals, approvals or workflows.
---

# Autopilot review

GeoFleet's Autopilot agents (Dispatch, Exceptions, Planning, Insights, Customer, Setup and the organisation's own) propose actions with a reason and a confidence. People approve them inside GeoFleet. These tools only read.

## Steps

1. `list_agents` for the agents and what each does.
2. `pending_approvals` for proposals waiting for a decision.
3. `agent_proposals` (optionally by `agent`) for recent proposals with reason, confidence and status.
4. `automation_activity` for what automation did recently; `list_workflows` for the workflows and whether they are on.

## Write-up

- Group by what needs a decision now versus what already happened.
- For each proposal give the order, the proposed action, the reason and the confidence.
- To approve or dismiss, tell the user to open Needs you in GeoFleet; nothing here can approve.
