#!/bin/bash
WEBHOOK_URL="https://hooks.slack.com/services/FAKE/WEBHOOK/URL"
MESSAGE="Sudo activity detected on $(hostname) at $(date)"


curl -X POST -H 'Content-type: application/json' \
--data "{\"text\":\"$MESSAGE\"}" $WEBHOOK_URL
