#!/usr/bin/env bash
# Install keyd and the Mac-style keyboard config.
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v keyd >/dev/null; then
  [ -d keyd ] || git clone https://github.com/rvaiya/keyd
  (cd keyd && make && sudo make install)
fi

sudo mkdir -p /etc/keyd
sudo cp default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
sudo keyd reload
echo "Done. Mac-style shortcuts are active."
