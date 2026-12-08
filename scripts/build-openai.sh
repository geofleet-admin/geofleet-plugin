#!/usr/bin/env bash
# Builds dist/geofleet-openai.zip for platform.openai.com/plugins (Codex layout) from the same
# skills as the Claude plugin. Listing, auth and test cases come from openai/.
set -euo pipefail
cd "$(dirname "$0")/.."
out=dist/openai
rm -rf dist && mkdir -p "$out/.codex-plugin" "$out/assets"
cp openai/plugin.json "$out/.codex-plugin/plugin.json"
cp openai/mcp.json "$out/.mcp.json"
cp -R skills "$out/skills"
cp README.md LICENSE "$out/"
if [ -d assets ]; then cp -R assets/. "$out/assets/"; fi
# Provider-neutral check: OpenAI rejects Claude-only references in skills.
if grep -rniE 'claude|\$\{CLAUDE_' "$out/skills"; then
  echo "Skills mention Claude: make them provider-neutral" >&2; exit 1
fi
for f in assets/logo.png assets/icon.png; do
  [ -f "$out/$f" ] || echo "warning: $f missing (required for review)" >&2
done
(cd "$out" && zip -qr ../geofleet-openai.zip . -x '.DS_Store')
echo "dist/geofleet-openai.zip"
