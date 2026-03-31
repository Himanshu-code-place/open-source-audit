#!/bin/bash
# Script 4: Log File Analyzer
# Author: Himanshu Gautam
# Usage: ./script4.sh /var/log/syslog [keyword]

LOGFILE=$1
KEYWORD=${2:-error}   # Default search term is 'error'
COUNT=0


# Security Check: Ensure the log file exists and is readable
if [ ! -f "$LOGFILE" ]; then
    echo "Error: Log file '$LOGFILE' not found or inaccessible."
    exit 1
fi

# Audit Process: Increment counter for every match found
# Note: In a live audit, we use 'grep -c' for speed, but this 
# loop demonstrates manual parsing logic.
while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# Output Results
echo "--------------------------------------"
echo "Log Audit Results for: $LOGFILE"
echo "Target Keyword: '$KEYWORD'"
echo "--------------------------------------"
echo "Last 5 matching entries:"
grep -i "$KEYWORD" "$LOGFILE" | tail -5

echo ""
echo "Summary: Keyword '$KEYWORD' appeared $COUNT times."
echo "--------------------------------------"
