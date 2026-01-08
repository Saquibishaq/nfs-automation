#!/bin/bash

if [ "$EUID" -ne 0 ]; then
  echo "Run as root"
  exit 1
fi

if [ "$1" == "server" ]; then
  ./server/install_nfs_server.sh
  ./server/configure_exports.sh
  ./server/start_services.sh

elif [ "$1" == "client" ]; then
  ./client/install_nfs_client.sh
  ./client/mount_share.sh
  ./client/verify_mount.sh

else
  echo "Usage: $0 server | client"
  exit 1
fi

