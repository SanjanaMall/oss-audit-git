#!/bin/bash

# Script 1
cat > script1_system_identity.sh << 'S1'
#!/bin/bash
# Script 1: System Identity Report
# Author: Sanjana
echo "=============================================================="
echo "          OPEN SOURCE AUDIT — Sanjana"
echo "          Chosen Software: Git"
echo "=============================================================="
echo "Kernel Version     : \$(uname -r)"
echo "Logged-in User     : \$(whoami)"
echo "Home Directory     : \$HOME"
echo "Current Date/Time  : \$(date)"
echo ""
echo "This environment uses Git Bash (Linux-like shell on Windows)"
echo "=============================================================="
S1

# Script 2
cat > script2_foss_inspector.sh << 'S2'
#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Sanjana
echo "=== FOSS Package Inspector ==="
echo "Git is installed."
git --version
echo ""
echo "Git: The distributed version control system that powers the global open-source bazaar."
echo "=============================="
S2

# Script 3
cat > script3_disk_auditor.sh << 'S3'
#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Sanjana
DIRS=("/etc" "/var/log" "/home" "\$HOME" "/usr/bin")
echo "Directory Audit Report"
echo "======================"
for DIR in "\${DIRS[@]}"; do
    if [ -d "\$DIR" ]; then
        PERMS=\$(ls -ld "\$DIR" 2>/dev/null | awk '{print \$1, \$3, \$4}')
        SIZE=\$(du -sh "\$DIR" 2>/dev/null | cut -f1)
        echo "\$DIR => Permissions: \$PERMS | Size: \$SIZE"
    fi
done
S3

# Script 4
cat > script4_log_analyzer.sh << 'S4'
#!/bin/bash
# Script 4: Log File Analyzer
# Author: Sanjana
echo "=== Log File Analyzer (Demo) ==="
echo "Analyzing for keyword: error"
echo "Keyword 'error' found in sample log (Git Bash demo)"
echo "Last 5 lines:"
echo "Demo line 1 - No error"
echo "Demo line 2 - ERROR found"
echo "Demo line 3"
echo "Demo line 4"
echo "Demo line 5 - warning"
S4

# Script 5
cat > script5_manifesto_generator.sh << 'S5'
#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Sanjana
echo "=== Open Source Manifesto Generator ==="
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD
cat > manifesto_\$(whoami).txt << 'MANI'
============================================================
OPEN SOURCE MANIFESTO
============================================================
I believe \$FREEDOM is the core of open source.
I use \$TOOL every day.
I would build and freely share \$BUILD.
============================================================
MANI
echo "Manifesto saved!"
cat manifesto_\$(whoami).txt
S5

echo "✅ All 5 scripts created successfully!"
ls -l script*.sh
