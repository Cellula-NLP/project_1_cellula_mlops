#!/bin/bash
# Run container with limits (256MB RAM, 50% of one CPU)
docker run -d --name limited-container --memory="256m" --cpus="0.5" alpine sh -c "while true; do echo 'working...' > /dev/null; done"

echo "Docker Stats........."
docker stats --no-stream limited-container

echo "Limits.............."
docker inspect limited-container | grep -E '"Memory"|"NanoCpus"'

# Stop
docker stop limited-container
docker rm limited-container


# Resource limits matter because if one container has a memory leak or uses 100% CPU, it can crash the host machine or starve other containers. Limits ensure fair sharing of server resources.
