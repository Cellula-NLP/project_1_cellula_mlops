#!/bin/bash
docker network create my-custom-network

# Run web server
docker run -d --name web-server --network my-custom-network nginx

echo "Fetching from web-server inside the network:"
docker run --rm --network my-custom-network alpine sh -c "apk add curl > /dev/null && curl web-server"

docker stop web-server && docker rm web-server
docker network rm my-custom-network


# User defined networks provide automatic DNS resolution. This means containers can talk to each other using their names (like web-server) as hostnames, making it easy for a client container to communicate without needing to publish host ports.
