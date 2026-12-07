#!/bin/bash
docker run -d --name nginx-8080 -p 8080:80 nginx
echo "Check local host .."
sleep 5
docker stop nginx-8080
docker rm nginx-8080
docker run -d --name nginx-9090 -p 9090:80 nginx
echo "Check http://localhost:9090"



# Host-port mapping (-p 8080:80) means you are connecting a port on your physical Mac (8080) to the internal port of the container (80). The container port is where the app actually listens; the host port is how you access it from your browser.
