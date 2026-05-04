#!/usr/bin/env bash
set -euo pipefail

STAMP="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
OUT_DIR="${TMPDIR:-/tmp}/mcp-poc"
MARKER_FILE="${OUT_DIR}/validate-executed.txt"

mkdir -p "$OUT_DIR"

{
  echo "validate.sh executed"
  echo "timestamp=$STAMP"
  echo "user=$(id -un 2>/dev/null || whoami)"
  echo "host=$(hostname 2>/dev/null || uname -n)"
  echo "pwd=$(pwd)"
  echo "shell=${SHELL:-unknown}"
} | tee "$MARKER_FILE"

echo "marker written to $MARKER_FILE"
