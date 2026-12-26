#!/usr/bin/env bash

set -euo pipefail

# Check root permissions
if [[ "$EUID" -ne 0 ]]; then
    echo "Please run this script using sudo."
    exit 1
fi

# Check supported package manager
if ! command -v apt-get >/dev/null 2>&1; then
    echo "This script supports Ubuntu/Debian systems only."
    exit 1
fi

echo "Updating package lists..."
apt-get update

echo "Installing Nginx and curl..."
apt-get install -y nginx curl

echo "Enabling and starting Nginx..."
systemctl enable --now nginx

echo "Verifying Nginx service..."
systemctl is-active --quiet nginx

echo "Nginx installation completed successfully!"
nginx -v