#!/bin/bash
set -e

bash scripts/check_ledger.sh
bash scripts/generate_ledger.sh

grep -q "TXN002" reports/ledger_report.md
grep -q "TXN005" reports/ledger_report.md

echo "All functional tests passed."
