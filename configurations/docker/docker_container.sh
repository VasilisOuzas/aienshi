
#!/usr/bin/env bash

# Start an existing container if it already exists
if docker container inspect open-webui >/dev/null 2>&1; then
    docker start open-webui
else
    # Create the container for the first time
    docker run -d \
      -p 3000:8080 \
      --add-host=host.docker.internal:host-gateway \
      -v open-webui:/app/backend/data \
      --name open-webui \
      --restart no \
      ghcr.io/open-webui/open-webui:main
fi
