#!/bin/bash
docker run -d --name my-nginx-container nginx
docker ps
docker logs my-nginx-container
docker stop my-nginx-container
docker ps -a
docker start my-nginx-container
docker ps



# An image is a read-only blueprint/template (like a recipe). A container is a running instance of that image (like the actual cake baked from the recipe).
