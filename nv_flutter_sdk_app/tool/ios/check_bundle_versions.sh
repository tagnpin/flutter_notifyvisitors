#!/bin/bash
set -euo pipefail

app="$1"
extension="$app/PlugIns/notifyvisitorsServiceExtension.appex"
for key in CFBundleShortVersionString CFBundleVersion; do
  app_value="$(plutil -extract "$key" raw "$app/Info.plist")"
  extension_value="$(plutil -extract "$key" raw "$extension/Info.plist")"
  if [[ -z "$app_value" || "$app_value" != "$extension_value" ]]; then
    echo "::error::Runner and its notification service extension have different $key values."
    exit 1
  fi
  echo "Runner and notification service extension $key match ($app_value)."
done
