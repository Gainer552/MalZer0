#!/bin/bash
set -euo pipefail

echo "----------------------------------------------------------"
echo "     MALWARE NEUTRALIZER — CONTAINMENT SCRIPT"
echo "----------------------------------------------------------"
echo
read -rp "Enter FULL EXACT PATH to the malicious file: " MALFILE

# Validate file exists
if [[ ! -f "$MALFILE" ]]; then
    echo "[ERROR] File does not exist: $MALFILE"
    exit 1
fi

# Extract filename
BASE=$(basename "$MALFILE")
TS=$(date +"%Y%m%d-%H%M%S")

echo
echo "[*] Target file: $MALFILE"
echo "[*] Filename: $BASE"
echo "[*] Timestamp: $TS"
echo

# 1. Move malware to /tmp
TMPPATH="/tmp/$BASE.$TS"
echo "[*] Moving malware to quarantine: $TMPPATH"
mv "$MALFILE" "$TMPPATH"

# 2. Strip all permissions
echo "[*] Removing all permissions from malware"
chmod 000 "$TMPPATH"

# 3. Create commented-out source copy
OUTFILE="./malware-sample-$TS.txt"
echo "[*] Creating commented malware sample: $OUTFILE"
awk '{print "# " $0}' "$TMPPATH" > "$OUTFILE"

# 4. Shred & delete original from /tmp
echo "[*] Securely shredding the malware..."
shred -v -z -n 3 "$TMPPATH"

echo "[*] Removing file with rm for good measure..."
sudo rm -f "$TMPPATH"

echo
echo "[+] Malware successfully neutralized."
echo "[+] Quarantined commented sample saved at: $OUTFILE"
echo "----------------------------------------------------------"
