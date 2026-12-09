# Session: Ollama + Open WebUI + DeepSeek 7B

- **Date:** 2026-12-09
- **System:** Ubuntu
- **Project area:** Local LLM / Ollama / Docker

## Goal
Run a local language model with Ollama and use it through the Open WebUI browser interface.

## Environment
- Ollama installed as a systemd service.
- Model: `deepseek-llm:7b`
- Open WebUI runs in Docker.
- Open WebUI host port: `3000`
- Ollama API port: `11434`

## Work completed

1. Checked the installed model with `ollama list`.
2. Confirmed the Ollama API responds at `http://localhost:11434/api/tags`.
3. Configured Ollama to listen on all interfaces using a systemd drop-in:
   `/etc/systemd/system/ollama.service.d/override.conf`
4. Reloaded systemd and restarted Ollama.
5. Verified the listener with `ss -tlnp | grep 11434`; it showed `*:11434`.
6. Connected Open WebUI to Ollama using:
   `http://host.docker.internal:11434`
7. Open WebUI initially returned:
   `registry.ollama.ai/library/deepseek-llm:7b does not support tools`
8. Disabled **Builtin Tools** for the model in Open WebUI. Normal chat then worked.

## Important configuration

The systemd drop-in contains:

```ini
[Service]
Environment="OLLAMA_HOST=0.0.0.0:11434"
```

The Open WebUI Ollama connection URL is:

```text
http://host.docker.internal:11434
```

## Useful commands

```bash
# Ollama
ollama list
ollama show deepseek-llm:7b
ollama ps
curl http://localhost:11434/api/tags

# systemd / network listener
sudo systemctl cat ollama
sudo systemctl status ollama
ss -tlnp | grep 11434

# Docker / Open WebUI
sudo docker ps -a
sudo docker logs --tail 100 open-webui
sudo docker exec open-webui curl http://host.docker.internal:11434/api/tags
```

## Problems encountered and solutions

### Ollama only listened on 127.0.0.1

**Symptom:** `ss` showed `127.0.0.1:11434`, so the Docker container could not reach the host service.

**Solution:** Created the systemd drop-in file at
`/etc/systemd/system/ollama.service.d/override.conf`, then ran:

```bash
sudo systemctl daemon-reload
sudo systemctl restart ollama
```

**Verification:** `ss -tlnp | grep 11434` showed `*:11434`.

### DeepSeek reported that it does not support tools

**Symptom:** Open WebUI displayed
`registry.ollama.ai/library/deepseek-llm:7b does not support tools`.

**Solution:** Disabled **Builtin Tools** for `deepseek-llm:7b` in the model settings. The model then responded normally to chat messages.

## Result
DeepSeek 7B runs through Ollama and is accessible from Open WebUI.

## Next steps
- Check whether Ollama is using the NVIDIA GPU or CPU/RAM with `ollama ps`.
- Record GPU offloading and performance observations.
- Evaluate other local models that fit the available hardware.
- Review firewall rules: Ollama currently listens on all interfaces.
