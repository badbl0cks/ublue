#!/usr/bin/env bash
# KMS capture (streams the GNOME lock screen) needs CAP_SYS_ADMIN on the binary.
# The RPM sets it via %caps; fail the build if it did not survive.
set -euo pipefail

bin="$(readlink -f /usr/bin/sunshine)"
getcap "${bin}" | grep -q 'cap_sys_admin'
