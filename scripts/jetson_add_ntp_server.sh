#!/bin/bash

FILE="/etc/systemd/timesyncd.conf"

sudo -v

if ! sudo grep -q "^NTP=" "$FILE"; then
    echo "NTP=0.arch.pool.ntp.org 1.arch.pool.ntp.org 2.arch.pool.ntp.org 3.arch.pool.ntp.org" | sudo tee -a "$FILE" >/dev/null
fi
if ! sudo grep -q "^FallbackNTP=" "$FILE"; then
    echo "FallbackNTP=0.pool.ntp.org 1.pool.ntp.org 0.us.pool.ntp.org" | sudo tee -a "$FILE" >/dev/null
fi

echo "$FILE updated"
cat $FILE

echo "### Restarting systemd-timesyncd.service ..."
sudo systemctl restart systemd-timesyncd.service
