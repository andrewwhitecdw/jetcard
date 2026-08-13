#!/bin/bash
set -euo pipefail

SCRIPT="${1:-./scripts/host_make_expandable_image.sh}"

fail() {
    echo "FAIL: $1"
    exit 1
}

# These tests exercise only argument validation, which exits before sudo -v.

# No arguments
if "$SCRIPT" >/dev/null 2>&1; then
    fail "zero args should fail"
fi

# Too few arguments
if "$SCRIPT" /dev/zero 10 >/dev/null 2>&1; then
    fail "two args should fail"
fi

# Too many arguments
if "$SCRIPT" /dev/zero 10 img extra >/dev/null 2>&1; then
    fail "four args should fail"
fi

# Non-numeric size
if "$SCRIPT" /dev/zero notanumber img >/dev/null 2>&1; then
    fail "non-numeric size should fail"
fi

