#!/bin/bash

echo "Starting NFS services..."

systemctl enable nfs-server 2>/dev/null || systemctl enable nfs-kernel-server
systemctl restart nfs-server 2>/dev/null || systemctl restart nfs-kernel-server

exportfs -v
