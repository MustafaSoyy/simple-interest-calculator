#!/bin/bash
# Simple interest calculator using user inputs: principal, rate, and time

# Bound each factor so the product fits in signed 64-bit arithmetic.
values=()
for prompt in "the principal" "rate of interest per year" "time period in years"; do
    echo "Enter $prompt:"
    IFS= read -r value || [[ -n $value ]] || value=""
    if [[ ! $value =~ ^[0-9]{1,6}$ ]]; then
        echo "Expected a non-negative whole number (1–6 digits)." >&2
        exit 2
    fi
    values+=("$((10#$value))")
done

interest=$((values[0] * values[1] * values[2] / 100))
echo "Simple Interest: $interest"
