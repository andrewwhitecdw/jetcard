#!/usr/bin/env bash
set -euo pipefail

# This test only validates the DIR announcement echo line; it does not run the
# rest of the script because that requires sudo/systemd side effects.

SCRIPT="scripts/jetson_install_nvresizefs_service.sh"
TEST_DIR="/tmp/nvresizefs_test_dir"

# Extract the line that prints the DIR value.
CMD="$(grep -n 'set to' "$SCRIPT" | head -n1 | cut -d: -f2-)"
[[ -n "$CMD" ]]

OUTPUT="$(DIR="$TEST_DIR" bash -c "$CMD")"

# After the fix, the literal string '${DIR}' must not appear.
[[ "$OUTPUT" != *'\${DIR}'* ]]
# The actual directory value must be present twice: '> /tmp/nvresizefs_test_dir set to /tmp/nvresizefs_test_dir'
[[ "$OUTPUT" == "> $TEST_DIR set to $TEST_DIR" ]]

