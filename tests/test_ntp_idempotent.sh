#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TMPDIR=$(mktemp -d)
TMP_BIN="$TMPDIR/bin"
mkdir -p "$TMP_BIN"

# Provide a fake sudo that drops options and runs the rest unprivileged.
cat > "$TMP_BIN/sudo" <<'EOF'
#!/bin/bash
while [ $# -gt 0 ] && [ "${1#-}" != "$1" ]; do
    shift
done
[ $# -eq 0 ] && exit 0
exec "$@"
EOF
chmod +x "$TMP_BIN/sudo"

# Provide a fake systemctl so the service restart is a no-op.
cat > "$TMP_BIN/systemctl" <<'EOF'
#!/bin/bash
exit 0
EOF
chmod +x "$TMP_BIN/systemctl"

export PATH="$TMP_BIN:$PATH"
export NTP_CONF_FILE="$TMPDIR/timesyncd.conf"

# Seed a minimal config file.
echo "[Time]" > "$NTP_CONF_FILE"

# Run the script twice.
"$SCRIPT_DIR/scripts/jetson_add_ntp_server.sh" > /dev/null
"$SCRIPT_DIR/scripts/jetson_add_ntp_server.sh" > /dev/null

ntp_count=$(grep -c "^NTP=" "$NTP_CONF_FILE" || true)
fallback_count=$(grep -c "^FallbackNTP=" "$NTP_CONF_FILE" || true)

rm -rf "$TMPDIR"

if [ "$ntp_count" -ne 1 ] || [ "$fallback_count" -ne 1 ]; then
    echo "FAIL: expected exactly 1 NTP= and 1 FallbackNTP= line, got $ntp_count and $fallback_count"
    exit 1
fi
