#!/bin/bash
docker volume create my-data-vol
docker run --name vol-test1 -v my-data-vol:/app/data alpine sh -c "echo 'This data persists!' > /app/data/test.txt"
docker rm vol-test1
docker run --name vol-test2 -v my-data-vol:/app/data alpine cat /app/data/test.txt
docker volume inspect my-data-vol
docker rm vol-test2

# Data persistence means the data survives even if the container is deleted
# Volumes are managed by Docker and are the preferred way to save database or model data.
