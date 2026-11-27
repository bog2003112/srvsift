#!/usr/bin/env bash
set -u

printf '\nSystem\n'
hostname
uptime

printf '\nMemory\n'
free -h

printf '\nDisk\n'
df -h -x tmpfs -x devtmpfs

printf '\nNetwork\n'
ip -brief address

if [ "$#" -gt 0 ]; then
    printf '\nServices\n'
    for service in "$@"; do
        printf '%s: ' "$service"
        systemctl is-active -- "$service" || true
    done
fi
