#!/usr/bin/env bash
set -e

# Record a terminal session with asciinema
# Usage:
#   ./record-terminal.sh demo.cast

OUTFILE="${1:-demo.cast}"
echo "[*] Recording terminal session to ${OUTFILE}"
echo "[*] Press Ctrl-D or type exit when finished"
asciinema rec "${OUTFILE}"
