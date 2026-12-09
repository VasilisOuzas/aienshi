# Local AI Lab

Personal technical notebook for experiments with local AI models and self-hosted tools.

## Goals
- Keep short, reproducible reports of each session.
- Store useful commands and small maintenance scripts.
- Record configuration decisions and troubleshooting steps.
- Make it easy to resume work after a break.

## Repository layout
- `reports/` — dated session reports.
- `scripts/` — reusable Bash scripts.
- `configurations/` — safe configuration examples (never secrets).
- `troubleshooting/` — errors and their solutions.
- `resources/` — useful documentation links.

## Current setup
- Host OS: Ubuntu
- Local model runtime: Ollama
- Model tested: `deepseek-llm:7b`
- Web interface: Open WebUI in Docker
- Ollama API: port `11434`
- Open WebUI: port `3000` on the host

## Quick checks
```bash
ollama list
ollama ps
curl http://localhost:11434/api/tags
sudo docker ps -a
sudo docker logs --tail 100 open-webui
```

## Security notes
- Do not commit API keys, passwords, tokens, private keys, `.env` files, or personal data.
- The current Ollama configuration listens on `0.0.0.0:11434`. This makes the API reachable beyond localhost. Do not expose port `11434` to the public Internet; restrict access with your firewall to trusted devices/networks.
- Keep this repository private if reports later contain machine details or other information you do not want public.

## Reports
Create one Markdown file per work session using the template in `reports/TEMPLATE.md`.
