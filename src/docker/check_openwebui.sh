#!/usr/bin/env bash
set -euo pipefail

echo "== Open WebUI container =="
sudo docker ps -a --filter name=open-webui

echo
echo "== Recent Open WebUI logs =="
sudo docker logs --tail 80 open-webui

echo
echo "== Ollama API reachable from container =="
sudo docker exec open-webui curl --fail --silent --show-error \
  http://host.docker.internal:11434/api/tags
echo
