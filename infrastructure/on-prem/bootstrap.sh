#!/usr/bin/env bash
set -euo pipefail

if ! command -v python3.12 &> /dev/null; then
    echo "Python 3.12 not found. Installing..."
    dnf install -y python3.12
else
    echo "Python 3.12 is already installed."
fi

python3.12 --version
