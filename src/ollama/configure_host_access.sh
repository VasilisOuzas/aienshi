#!/usr/bin/env bash
set -euo pipefail

# Allow Docker containers to reach Ollama through the host gateway.
# This binds Ollama to all interfaces. Restrict port 11434 with your firewall;
# do not expose it to the public Internet.

dropin_dir="/etc/systemd/system/ollama.service.d"
dropin_file="${dropin_dir}/override.conf"

sudo mkdir -p "$dropin_dir"
sudo tee "$dropin_file" >/dev/null <<'EOF'
[Service]
Environment="OLLAMA_HOST=0.0.0.0:11434"
EOF

sudo systemctl daemon-reload
sudo systemctl restart ollama

echo "Current Ollama listener:"
ss -tlnp | grep ':11434' || true

echo
