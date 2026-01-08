#!/bin/bash

read -p "Enter Server IP address: " SERVER_IP
read -p "Enter directory to share (server path): " SHARE_DIR
read -p "Enter local mount point: " MOUNT_POINT

mkdir -p "$MOUNT_POINT"

mount -t nfs "$SERVER_IP:$SHARE_DIR" "$MOUNT_POINT"

grep -qxF "$SERVER_IP:$SHARE_DIR $MOUNT_POINT nfs defaults 0 0" /etc/fstab || \
echo "$SERVER_IP:$SHARE_DIR $MOUNT_POINT nfs defaults 0 0" >> /etc/fstab
