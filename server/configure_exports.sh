#!/bin/bash

read -p "Enter Client IP address: " CLIENT_IP
read -p "Enter directory to share: " SHARE_DIR

mkdir -p "$SHARE_DIR"
chmod 777 "$SHARE_DIR"

EXPORT_LINE="$SHARE_DIR $CLIENT_IP(rw,sync,no_root_squash)"

grep -qxF "$EXPORT_LINE" /etc/exports || echo "$EXPORT_LINE" >> /etc/exports

exportfs -rav
