#!/bin/bash

# Root check
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (use sudo)"
  exit 1
fi

while true; do
  echo "=============================="
  echo "   NFS AUTOMATION TOOL"
  echo "=============================="
  echo "1) Setup NFS Server"
  echo "2) Setup NFS Client"
  echo "3) Exit"
  echo "=============================="
  read -p "Enter your choice [1-3]: " choice

  case $choice in
    1)
      echo "Starting NFS Server setup..."
      ./server/install_nfs_server.sh
      ./server/configure_exports.sh
      ./server/start_services.sh
      echo "NFS Server setup completed."
      ;;
    2)
      echo "Starting NFS Client setup..."
      ./client/install_nfs_client.sh
      ./client/mount_share.sh
      ./client/verify_mount.sh
      echo "NFS Client setup completed."
      ;;
    3)
      echo "Exiting..."
      exit 0
      ;;
    *)
      echo "Invalid choice. Please select 1, 2, or 3."
      ;;
  esac

  echo
done

