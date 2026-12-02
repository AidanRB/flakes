#!/usr/bin/env bash
set -euo pipefail

if (( $# != 1)); then
  echo "Usage: $0 WEBHOOK_FILE" >&2
  exit 2
fi

WEBHOOK_FILE=$1

if [[ ! -r "$WEBHOOK_FILE" ]]; then
  echo "Webhook file is not readable: $WEBHOOK_FILE" >&2
  exit 1
fi

read -r WEBHOOK_URL < "$WEBHOOK_FILE"

FAILED_UNITS=$(
  systemctl --failed --no-legend --no-pager --plain |
    awk '{print $1}'
)

if [[ -n "$FAILED_UNITS" ]]; then
  PAYLOAD=$(
    jq -n \
      --arg username "$(hostname)" \
      --arg content "**Failed units**\n${FAILED_UNITS}" \
      '{username: $username, content: $content}'
  )

  curl --fail-with-body --silent --show-error \
    -H 'Content-Type: application/json' \
    --data "$PAYLOAD" \
    "$WEBHOOK_URL"
fi