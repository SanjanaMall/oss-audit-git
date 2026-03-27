#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Sanjana

echo "=== Open Source Manifesto Generator ==="
echo ""

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

cat > manifesto_sanjana.txt << EOF
============================================================
OPEN SOURCE MANIFESTO — $(date '+%d %B %Y')
============================================================
I, Sanjana, strongly believe that $FREEDOM is the heart of open source.
Every day I rely on $TOOL, which represents true collaborative freedom.
If I could build and freely share one thing with the world, it would be $BUILD.

Open source is not just software — it is a movement that empowers everyone.
============================================================
EOF

echo ""
echo "Manifesto saved as manifesto_sanjana.txt"
cat manifesto_sanjana.txt
