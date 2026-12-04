#!/usr/bin/env bash

set -euo pipefail

workspace_id="$(
  herdr workspace list |
    jq -er '.result.workspaces[] | select(.focused) | .workspace_id'
)"

tab_id="$(
  herdr tab list |
    jq -r --arg workspace_id "$workspace_id" '
      [
        .result.tabs[]
        | select(.workspace_id == $workspace_id and .label == "scratch")
      ]
      | first
      | .tab_id // empty
    '
)"

if [[ -n "$tab_id" ]]; then
  herdr tab focus "$tab_id"
else
  herdr tab create --workspace "$workspace_id" --label scratch --focus
fi
