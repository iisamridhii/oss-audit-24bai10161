#!/bin/bash
# Script 2: FOSS Package Inspector

PACKAGE="apache2"

echo "=============================================="
echo "     FOSS PACKAGE INSPECTOR"
echo "=============================================="
echo ""

if dpkg -l $PACKAGE 2>/dev/null | grep -q "^ii"; then
    echo "✓ $PACKAGE is INSTALLED"
    echo ""
    VERSION=$(apache2 -v | grep "Server version" | awk '{print $3}')
    echo "Version: $VERSION"
    echo "License: Apache License 2.0"
else
    echo "✗ $PACKAGE is NOT installed"
fi

echo ""
echo "=============================================="
echo "     PHILOSOPHY NOTES"
echo "=============================================="

case $PACKAGE in
    apache2)
        echo ""
        echo "Apache HTTP Server Philosophy:"
        echo "• Created in 1995 at NCSA"
        echo "• Name means 'A Patchy Server'"
        echo "• Powers ~30% of websites"
        ;;
esac
echo ""
echo "=============================================="