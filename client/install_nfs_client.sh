#!/bin/bash

echo "Installing NFS client packages..."

if command -v apt >/dev/null; then
  apt update -y
  apt install -y nfs-common
elif command -v yum >/dev/null; then
  yum install -y nfs-utils
else
  echo "Unsupported OS"
  exit 1
fi
