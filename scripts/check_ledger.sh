#!/bin/bash
set -e

ERRORS=0

for file in batches/*.csv; do
if [ ! -f "$file" ]; then
echo "ERROR: Missing CSV files"
exit 1
fi
HEADER=$(head -n 1 "$file")

if [ "$HEADER" != "transaction_id,amount,currency,status" ]; then
    echo "ERROR: Invalid CSV header in $file"
    ERRORS=1
fi

while IFS=, read -r id amount currency status; do
    [[ "$id" == "transaction_id" ]] && continue

        if [[ -z "$id" || -z "$amount" || -z "$currency" || -z "$status" ]]; then
        echo "ERROR: Invalid row in $file"
        ERRORS=1
    fi
done < "$file"
done

if [ "$ERRORS" -ne 0 ]; then
exit 1
fi

echo "CSV validation passed."
