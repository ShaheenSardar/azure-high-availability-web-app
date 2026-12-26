#!/usr/bin/env bash

set -u

# Default URL or custom URL
URL="${1:-http://localhost}"

echo "Checking website: $URL"

# Send HTTP request
HTTP_STATUS=$(curl --silent 
    --output /dev/null 
    --write-out '%{http_code}' 
    --max-time 5 
    "$URL") || {
        echo "FAIL: Unable to connect to website."
        exit 1
    }

echo "HTTP Status: $HTTP_STATUS"

# Validate response
if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "PASS: Website is healthy."
    exit 0
else
    echo "FAIL: Website returned HTTP $HTTP_STATUS."
    exit 1
fi