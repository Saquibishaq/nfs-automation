#!/bin/bash

echo "Verifying NFS mount..."

mount | grep nfs || echo "NFS mount not found"
