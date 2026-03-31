#!/bin/bash
# Script 5: Open Source Manifesto Generator

echo "=============================================="
echo "     OPEN SOURCE MANIFESTO GENERATOR"
echo "=============================================="
echo ""

read -p "1. Name one open-source tool you use daily: " TOOL
read -p "2. What does 'freedom' mean to you? (one word): " FREEDOM
read -p "3. Name something you would build and share: " BUILD

DATE=$(date "+%B %d, %Y")
USERNAME=$(whoami)
OUTPUT="manifesto_${USERNAME}_$(date +%Y%m%d).txt"

cat > "$OUTPUT" << EOF
========================================
     OPEN SOURCE MANIFESTO
========================================
Generated: $DATE
By: $USERNAME

My Philosophy:
I use $TOOL daily. '$FREEDOM' means
understanding and sharing software.

I would build and share $BUILD freely.

Signed,
$USERNAME
========================================
EOF

echo ""
echo "✅ Manifesto saved to: $OUTPUT"
cat "$OUTPUT"