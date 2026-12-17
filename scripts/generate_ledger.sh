#!/bin/bash
set -e

THRESHOLD=550
OUTPUT="reports/ledger_report.md"

mkdir -p reports

echo "# Payment Ledger Report" > "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Threshold: $THRESHOLD USD" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "| Transaction ID | Amount | Currency | Status |" >> "$OUTPUT"
echo "|---|---:|---|---|" >> "$OUTPUT"

for file in batches/*.csv; do
tail -n +2 "$file" | while IFS=, read -r id amount currency status; do
echo "| $id | $amount | $currency | $status |" >> "$OUTPUT"

    if [ "$amount" -ge "$THRESHOLD" ]; then
        echo "High Value Transaction: $id - $amount $currency" >> "$OUTPUT"
    fi
done
done

echo "Ledger generated successfully."
