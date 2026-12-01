#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

echo part one
cat "$SCRIPT_DIR/input.txt" | sort | uniq -c | sort -nr | head -n3 | sed -E 's/^ *[0-9]+ //' | paste -sd '*' - | bc

echo
echo part two
cat "$SCRIPT_DIR/input.txt" | sort | uniq -c | sort -nr | tail -n3 | sed -E 's/^ *[0-9]+ //' | paste -sd '*' - | bc
