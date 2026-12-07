#!/bin/bash
# create app
echo 'from http.server import BaseHTTPRequestHandler, HTTPServer
class H(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"Hello from Docker Compose")
HTTPServer(("0.0.0.0", 5000), H).serve_forever()' > app.py

# Create Dockerfile
cat <<EOF > Dockerfile
FROM python:3.9-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
EOF

# Create Compose file
cat <<EOF > docker-compose.yml
version: '3.8'
services:
  web:
    build: .
    ports:
      - "5000:5000"
EOF

# Run compose
docker compose up -d

# Check status and logs
docker compose ps
docker compose logs

# Stop it
docker compose down


# Compose simplifies managing multi-container apps because everything (networks, volumes, services, ports) is defined in a single YAML file. You can spin up the whole environment with one command (docker-compose up) instead of running multiple long docker run commands.
