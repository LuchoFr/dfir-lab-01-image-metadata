#!/usr/bin/env bash
set -euo pipefail

# Forensic Image Metadata Lab

# This script reproduces the final analysis workflow.

# It assumes that the evidence file already exists at:

# evidence/raw/foto-case-1.jpg

RAW_FILE="evidence/raw/foto-case-1.jpg"
WORKING_FILE="evidence/working/foto-case-1-working.jpg"

mkdir -p evidence/working hashes output reports

echo "[+] Checking required tools..."

command -v sha256sum >/dev/null 2>&1 || { echo "sha256sum is required"; exit 1; }
command -v file >/dev/null 2>&1 || { echo "file is required"; exit 1; }
command -v stat >/dev/null 2>&1 || { echo "stat is required"; exit 1; }
command -v exiftool >/dev/null 2>&1 || { echo "exiftool is required"; exit 1; }

echo "[+] Recording tool versions..."

{
echo "Date: $(date --iso-8601=seconds)"
echo "System: $(uname -a)"
echo
echo "sha256sum: $(sha256sum --version | head -n 1)"
echo "file: $(file --version | head -n 1)"
echo "stat: $(stat --version | head -n 1)"
echo "exiftool: $(exiftool -ver)"
} | tee output/tool_versions.txt

echo "[+] Verifying raw evidence exists..."

if [[ ! -f "$RAW_FILE" ]]; then
echo "Raw evidence file not found: $RAW_FILE"
echo "Place an authorized sample image in evidence/raw/ before running this script."
exit 1
fi

echo "[+] Marking raw evidence as read-only..."

chmod 444 "$RAW_FILE"

echo "[+] Creating working copy..."

cp "$RAW_FILE" "$WORKING_FILE"
chmod 444 "$WORKING_FILE"

echo "[+] Generating SHA-256 manifest..."

sha256sum "$RAW_FILE" "$WORKING_FILE" | tee hashes/sha256_manifest.txt

echo "[+] Comparing SHA-256 digests..."

RAW_HASH="$(sha256sum "$RAW_FILE" | awk '{print $1}')"
WORKING_HASH="$(sha256sum "$WORKING_FILE" | awk '{print $1}')"

if [[ "$RAW_HASH" == "$WORKING_HASH" ]]; then
echo "Integrity check result: MATCH" | tee output/integrity_verification.txt
else
echo "Integrity check result: MISMATCH" | tee output/integrity_verification.txt
exit 1
fi

echo "[+] Identifying file format..."

file "$WORKING_FILE" | tee output/file_identification.txt

echo "[+] Extracting filesystem metadata..."

stat "$WORKING_FILE" | tee output/filesystem_metadata.txt

echo "[+] Extracting metadata with ExifTool..."

exiftool "$WORKING_FILE" | tee output/exiftool_metadata.txt

echo "[+] Analysis workflow completed."
