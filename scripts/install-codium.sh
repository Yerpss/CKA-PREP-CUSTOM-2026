#!/usr/bin/env bash
# Install VSCodium (open-source VS Code) for use in the Killercoda simulated
# desktop. Requires a paid Killercoda subscription for the GUI desktop.
set -euo pipefail
echo "Installing VSCodium..."
wget -qO- https://download.vscodium.com/debs/pub.gpg \
  | gpg --dearmor \
  | sudo dd of=/usr/share/keyrings/vscodium-archive-keyring.gpg
echo 'deb [signed-by=/usr/share/keyrings/vscodium-archive-keyring.gpg] https://download.vscodium.com/debs vscodium main' \
  | sudo tee /etc/apt/sources.list.d/vscodium.list
sudo apt-get update
sudo apt-get install -y codium
echo "Done. Launch with: codium --no-sandbox --user-data-dir ."
