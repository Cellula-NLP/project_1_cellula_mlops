#!/bin/bash
docker pull nginx:latest
docker images nginx:latest
docker inspect --format='Architecture: {{.Architecture}}' nginx:latest
docker inspect --format='Env: {{.Config.Env}}' nginx:latest
docker inspect --format='Ports: {{.Config.ExposedPorts}}' nginx:latest
