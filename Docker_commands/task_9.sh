#!/bin/bash
echo 'print("Hello from my custom Docker image")' > app.py

cat <<EOF > Dockerfile
FROM python:3.9-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
EOF

docker build -t my-python-image .
docker run my-python-image


# FROM: Sets the base image (Python).
# WORKDIR: Sets the working directory inside the container.
# COPY: Copies files from your Mac into the container.
# CMD: The default command that runs when the container starts.
