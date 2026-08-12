#!/bin/bash

URL="${1:-http://localhost:4499}"

echo "========================================"
echo "      APPLICATION HEALTH CHECK"
echo "========================================"
echo "URL: $URL"
echo "Date: $(date)"
echo ""

HTTP_STATUS=$(curl -L -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ || "$HTTP_STATUS" =~ ^3[0-9][0-9]$ ]]; then
    echo "STATUS: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
else
    echo "STATUS: DOWN"
    echo "HTTP Status Code: $HTTP_STATUS"
fi

echo ""
echo "Health check completed."
echo "========================================"