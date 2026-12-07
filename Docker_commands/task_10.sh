#!/bin/bash

docker pull python:3.9-slim
docker pull python:3.10-slim

docker images python


cat <<EOF > Dockerfile
FROM python:3.10-slim
CMD ["python", "-c", "print('Using specific tag')"]
EOF
docker build -t my-tagged-image:v1.0 .

docker run my-tagged-image:v1.0


# Relying on latest creates inconsistent results because latest is a moving target. If a new version is released, your build might break. Pinning a tag (like 3.10-slim) guarantees your app runs on the exact version you tested it on.
