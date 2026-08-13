#!/bin/bash

FILE="${NTP_CONF_FILE:-/etc/systemd/timesyncd.conf}"

NTP_SERVERS="0.arch.pool.ntp.org 1.arch.pool.ntp.org 2.arch.pool.ntp.org 3.arch.pool.ntp.org"
FALLBACK_NTP="0.pool.ntp.org 1.pool.ntp.org 0.us.pool.ntp.org"

update_or_append() {
    local key="$1"
    local value="$2"
    local file="$3"
    if grep -q "^${key}=" "$file"; then
        sudo sed -i "s|^${key}=.*|${key}=${value}|" "$file"
    else
        echo "${key}=${value}" | sudo tee -a "$file" > /dev/null
    fi
}

sudo -v

update_or_append "NTP" "$NTP_SERVERS" "$FILE"
update_or_append "FallbackNTP" "$FALLBACK_NTP" "$FILE"

echo "$FILE updated"
cat "$FILE"

echo "### Restarting systemd-timesyncd.service ..."
sudo systemctl restart systemd-timesyncd.service
