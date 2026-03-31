#!/bin/bash
# Script 3: Disk and Permission Auditor

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "=============================================="
echo "     DIRECTORY AUDIT REPORT"
echo "=============================================="
echo ""

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" 2>/dev/null | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        echo "📁 $DIR"
        echo "   Permissions: $PERMS"
        echo "   Size: $SIZE"
        echo ""
    fi
done

echo "=============================================="
echo "     APACHE-SPECIFIC AUDIT"
echo "=============================================="

if [ -d "/etc/apache2" ]; then
    echo ""
    echo "Apache Config: /etc/apache2"
    echo "Permissions: $(ls -ld /etc/apache2 | awk '{print $1, $3, $4}')"
fi

if [ -d "/var/log/apache2" ]; then
    echo ""
    echo "Apache Logs: /var/log/apache2"
    echo "Log size: $(du -sh /var/log/apache2 | cut -f1)"
fi

echo ""
echo "=============================================="