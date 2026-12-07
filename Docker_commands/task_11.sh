#!/bin/bash

echo 'import requests
print("Calculation 2+2 =", 2+2)
print("Greeting from my app")' > main.py
echo 'requests' > requirements.txt

# Create Dockerfile
cat <<EOF > Dockerfile
FROM python:3.9-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY main.py .
CMD ["python", "main.py"]
EOF

docker build -t my-python-app .
docker run my-python-app
