#!/bin/bash
# Fails when the version differs between plugin.json, marketplace.json and gemini-extension.json.
cd "$(dirname "$0")" || exit 2
v=$(node -p 'const r=f=>require("./"+f);[r(".claude-plugin/plugin.json").version,r(".claude-plugin/marketplace.json").plugins[0].version,r("gemini-extension.json").version].join(" ")')
[ "$(echo $v | tr ' ' '\n' | sort -u | wc -l)" -eq 1 ] || { echo "drift: versions differ (plugin.json, marketplace.json, gemini-extension.json): $v"; exit 1; }
echo "no drift ($v)"
