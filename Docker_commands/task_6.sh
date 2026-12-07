#!/bin/bash
docker run --name env-test -e MY_SECRET_MESSAGE="Cellula Internship123" alpine sh -c "printenv MY_SECRET_MESSAGE"
docker inspect env-test | grep -A 2 "MY_SECRET_MESSAGE"
docker rm env-test

# Environment variables are useful because they allow you to
# change an application's configuration
# (like database passwords or API keys) without having to
# rebuild the Docker image
