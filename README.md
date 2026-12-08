# GeoFleet plugin

Connect your AI assistant to [GeoFleet](https://geofleet.ai), the delivery and fleet operations
platform. Ask about your orders, trips, drivers and vehicles, see live locations, and get delivery
reports (SLA breaches, failure reasons, hub performance, driver leaderboard) and Autopilot
proposals, all in plain language.

## What it does

- **MCP connector**: GeoFleet's remote MCP server (`https://api.geofleet.ai/v1/commander/mcp`).
  You sign in with your GeoFleet account; the assistant sees only what your role and hubs allow.
- **Skills** that teach the assistant common jobs:
  - `geofleet-ops-briefing`: a daily operations briefing
  - `geofleet-late-deliveries`: why deliveries are late or failing
  - `geofleet-driver-review`: driver performance and attendance
  - `geofleet-autopilot-review`: Autopilot agents, proposals and approvals

Everything is **read-only**: the plugin cannot assign, edit or delete anything in GeoFleet.

## Requirements

A GeoFleet account on a plan that includes the AI connector. Ask your GeoFleet admin or
[contact us](https://geofleet.ai/contact).

## Install

- **Claude Code**: `/plugin install geofleet@claude-plugins-official`
- **Claude (web, desktop)**: add GeoFleet from the connector directory.
- **ChatGPT**: add GeoFleet from the ChatGPT app directory.

## Privacy and support

- Privacy policy: https://geofleet.ai/privacy
- Docs: https://geofleet.ai/docs/ai-connector
- Support: support@geofleet.ai

## Repository layout

- `.claude-plugin/plugin.json`, `.mcp.json`, `skills/`: the Claude plugin.
- `openai/`: OpenAI listing and review data; `scripts/build-openai.sh` builds the ZIP for
  platform.openai.com/plugins from the same skills.
