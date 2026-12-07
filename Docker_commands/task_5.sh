#!/bin/bash
docker create -it --name ubuntu-test ubuntu
docker start ubuntu-test
docker exec ubuntu-test echo "Hello from inside Ubuntu!"
docker logs ubuntu-test
docker stop ubuntu-test
docker restart ubuntu-test
docker rm -f ubuntu-test
