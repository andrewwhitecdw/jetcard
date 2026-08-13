#!/bin/bash

DIR="/opt/nvidia/l4t-usb-device-mode/"

sudo -v

sudo cp $DIR/nv-l4t-usb-device-mode.sh $DIR/nv-l4t-usb-device-mode.sh.orig
sudo cp $DIR/nv-l4t-usb-device-mode-stop.sh $DIR/nv-l4t-usb-device-mode-stop.sh.orig

echo "### Before"
grep 'dhcpd_.*=' "$DIR/nv-l4t-usb-device-mode.sh"
grep 'dhcpd_.*=' "$DIR/nv-l4t-usb-device-mode-stop.sh"

for f in "$DIR/nv-l4t-usb-device-mode.sh" "$DIR/nv-l4t-usb-device-mode-stop.sh"; do
    sudo sed -i 's|${script_dir}/dhcpd.leases|/run/dhcpd.leases|g' "$f"
    sudo sed -i 's|${script_dir}/dhcpd.pid|/run/dhcpd.pid|g' "$f"
done

echo "### After"
grep 'dhcpd_.*=' "$DIR/nv-l4t-usb-device-mode.sh"
grep 'dhcpd_.*=' "$DIR/nv-l4t-usb-device-mode-stop.sh"
