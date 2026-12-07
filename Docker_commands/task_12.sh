#!/bin/bash

mkdir -p __pycache__ .git
touch __pycache__/test.pyc .git/config


cat <<EOF > .dockerignore
__pycache__/
.git/
*.pyc
.venv/
env/
EOF

# rebuild
docker build -t my-python-app-ignored .

# Verify by listing files inside the image
echo "Files inside the image:"
docker run --rm my-python-app-ignored ls -la


# .dockerignore reduces build time by not sending unnecessary files to the Docker daemon. It also prevents sensitive files (like .git configs or .env files with passwords) from accidentally being baked into the image.
