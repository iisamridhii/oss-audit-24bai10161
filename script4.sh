#!/bin/bash
# Script 4: Log File Analyzer

LOGFILE="${1:-/var/log/apache2/error.log}"
KEYWORD="${2:-error}"
COUNT=0

echo "=============================================="
echo "     LOG FILE ANALYZER"
echo "=============================================="
echo ""

if [ ! -f "$LOGFILE" ]; then
    echo "❌ Log file not found: $LOGFILE"
    exit 1
fi

while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "Found '$KEYWORD' $COUNT times"
echo ""

if [ $COUNT -gt 0 ]; then
    echo "Last 5 occurrences:"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
fi

echo ""
echo "=============================================="