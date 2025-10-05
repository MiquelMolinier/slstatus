#!/bin/sh
STATUS=$(ip -o link show | awk '$2=="eno1:" {print $9}')
[ "$STATUS" = "UP" ] && RET="󰈁" || RET="󰈂"
echo "$RET"
