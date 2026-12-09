# Common errors

## `does not support tools`

Example:
`registry.ollama.ai/library/deepseek-llm:7b does not support tools`

For the tested DeepSeek 7B model, disabling **Builtin Tools** in the model's
Open WebUI settings resolved the issue. This is separate from Ollama network
connectivity.

## Ollama is listening only on 127.0.0.1:11434

Check:
```bash
ss -tlnp | grep 11434
sudo systemctl cat ollama
```

For Docker-to-host access, configure the Ollama systemd drop-in with
`OLLAMA_HOST=0.0.0.0:11434`, reload systemd, and restart Ollama. See
`scripts/ollama/configure-host-access.sh`.

## Docker permission denied

If Docker reports permission denied on `/var/run/docker.sock`, using `sudo
docker ...` is a temporary way to run the command. Do not use `newgrp docker`
unless your user has been correctly added to the `docker` group and you know
the account password. Membership in the Docker group effectively grants
root-level control of the host.
