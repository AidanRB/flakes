#!/usr/bin/env bash
set -euo pipefail

if (( $# != 1)); then
  echo "Usage: $0 WEBHOOK_FILE" >&2
  exit 2
fi

# sleep for 30 seconds to allow systemd to finish starting units
sleep 30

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

HOSTNAME_VALUE=$(hostname)

if [[ -n "$FAILED_UNITS" ]]; then
  PAYLOAD=$(
    jq -n \
      --arg username "$HOSTNAME_VALUE" \
      --arg units "$FAILED_UNITS" \
      '{username: $username, content: ("# Failed units\n" + $units)}'
  )

  curl --fail-with-body --silent --show-error \
    -H 'Content-Type: application/json' \
    --data "$PAYLOAD" \
    "$WEBHOOK_URL"
fi