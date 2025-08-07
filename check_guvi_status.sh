#!/bin/bash

status_code=$(curl -o /dev/null -s -w "%{http_code}" https://www.guvi.in)
echo "HTTP Status Code: $status_code"

if [[ "$status_code" -ge 200 && "$status_code" -lt 300 ]]; then
    echo "Success: The site is accessible."
else
    echo "Failure: The site is not accessible (Error Code: $status_code)."
fi

