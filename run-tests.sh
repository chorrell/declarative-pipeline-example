#!/usr/bin/env bash
# Example script that takes the place of a real test command.
set -euo pipefail

suite="${1:?Usage: run-tests.sh SUITE}"

echo "Running ${suite} tests"
