#!/bin/bash

# Create Dockerfile
cat > Dockerfile << 'EOF'
FROM python:3.9-slim
WORKDIR /app
COPY . /app
ENV PIP_PROGRESS_BAR=off
RUN pip install --no-cache-dir flask
EXPOSE 8080
CMD ["python", "exam-app.py"]
EOF

# Build the image
docker build -t exam-app .

# Remove old container if exists
docker rm -f exam-app 2>/dev/null || true

# Run the container
docker run -d -p 8080:8080 --name exam-app exam-app
