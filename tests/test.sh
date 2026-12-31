#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."

check() {
    local principal=$1 rate=$2 years=$3 expected=$4 output
    output=$(printf '%s\n' "$principal" "$rate" "$years" | bash simple-interest.sh)
    if [[ ${output##*$'\n'} != "Simple Interest: $expected" ]]; then
        printf 'FAIL (%s, %s, %s): expected %s, got %s\n' "$principal" "$rate" "$years" "$expected" "$output" >&2
        exit 1
    fi
    printf 'PASS (%s, %s, %s) -> %s\n' "$principal" "$rate" "$years" "$expected"
}

check 1000 5 2 100
output=$(printf '1000\n5\n2' | bash simple-interest.sh)
[[ ${output##*$'\n'} == 'Simple Interest: 100' ]]
check 2500 12 3 900
check 1000 0 5 0
check 1000 5 0 0
check 0 5 2 0
check 199 5 1 9  # Bash integer division truncates 9.95.

check 008 50 1 4
check 999999 999999 999999 9999970000029999
for invalid in '' -1 1.5 1000000 '1+1'; do
    status=0
    printf '%s\n' "$invalid" 5 2 | bash simple-interest.sh >/dev/null 2>&1 || status=$?
    [[ $status == 2 ]] || { echo "Unexpected status for '$invalid'"; exit 1; }
done
