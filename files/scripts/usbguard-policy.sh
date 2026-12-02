#!/usr/bin/env bash
# USBGuard baseline (enforced without GNOME's integration):
# - devices present when the daemon starts are allowed (PresentDevicePolicy=allow),
#   so a new keyboard can always be brought in by rebooting with it attached;
# - other devices must match a per-device rule (ID, serial, descriptor hash),
#   generated on first boot by usbguard-generate-policy.service;
# - anything else plugged in later is blocked (ImplicitPolicyTarget=block).
# Allow a new device with: sudo usbguard allow-device -p <id>
set -euo pipefail

conf=/etc/usbguard/usbguard-daemon.conf
sed -i -E 's/^PresentDevicePolicy=.*/PresentDevicePolicy=allow/' "${conf}"
# Stock config gives wheel full IPC access (add rules, change policy) without a
# password. Drop that; wheel only gets the listen access granted below.
sed -i -E 's/^IPCAllowedGroups=.*/IPCAllowedGroups=/' "${conf}"
grep -q '^PresentDevicePolicy=allow$' "${conf}"
grep -q '^ImplicitPolicyTarget=block$' "${conf}"
grep -q '^IPCAllowedGroups=$' "${conf}"

# Listen-only IPC for wheel, enough for usbguard-notifier's desktop notifications.
usbguard add-user -g wheel -d listen
