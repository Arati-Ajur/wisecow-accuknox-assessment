#!/bin/bash

URL="https://wisecow.local:8443"

echo "=================================="
echo "    APPLICATION HEALTH CHECK"
echo "=================================="

HTTP_STATUS=$(curl -k -s -o /dev/null \
    -w "%{http_code}" \
    --resolve wisecow.local:8443:127.0.0.1 \
    --max-time 10 "$URL")

if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$|^3[0-9][0-9]$ ]]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: $HTTP_STATUS"
    exit 1
fi

echo "=================================="
