#!/bin/bash

mkdir -p my_local_website
echo "This is the ORIGINAL text from my Mac." > my_local_website/index.html

docker run -d --name nginx-bind-test -p 8081:80 -v "$(pwd)/my_local_website:/usr/share/nginx/html" nginx

echo "Original content in container:"
docker exec nginx-bind-test cat /usr/share/nginx/html/index.html

echo "This is the UPDATED text from my Mac!" > my_local_website/index.html

echo "Updated content in container (should reflect the change):"
docker exec nginx-bind-test cat /usr/share/nginx/html/index.html
docker stop nginx-bind-test
docker rm nginx-bind-test



# A bind mount links a specific directory on your host machine to the container (useful for development). A named volume is managed entirely by Docker in a hidden directory (useful for persistent databases).
