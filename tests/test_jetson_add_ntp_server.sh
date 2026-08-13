#!/usr/bin/env bash
# Integration test for scripts/jetson_add_ntp_server.sh
#
# Mocks sudo/systemctl and overrides FILE so the test can run without
# privileges and without touching the real system config.

set -euo pipefail

TMP_CONFIG=$(mktemp)
trap 'rm -f "$TMP_CONFIG"' EXIT
export FILE="$TMP_CONFIG"

sudo() {
    if [ "$1" = "-v" ]; then
        return 0
    fi
    "$@"
}
systemctl() { :; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../scripts/jetson_add_ntp_server.sh"

grep -q "^NTP=" "$TMP_CONFIG"
grep -q "^FallbackNTP=" "$TMP_CONFIG"

[ "$(grep -c "^NTP=" "$TMP_CONFIG")" -eq 1 ]
[ "$(grep -c "^FallbackNTP=" "$TMP_CONFIG")" -eq 1 ]

# Run a second time to verify idempotency.
source "$SCRIPT_DIR/../scripts/jetson_add_ntp_server.sh"

[ "$(grep -c "^NTP=" "$TMP_CONFIG")" -eq 1 ]
[ "$(grep -c "^FallbackNTP=" "$TMP_CONFIG")" -eq 1 ]

echo "PASS"
