# Open WebUI → Ollama connection

In Open WebUI, configure the Ollama API connection with:

```text
http://host.docker.internal:11434
```

For models without native tool-calling support (such as the `deepseek-llm:7b`
configuration tested in the first report), disable **Builtin Tools** in that
model's settings if Open WebUI returns a `does not support tools` error.
