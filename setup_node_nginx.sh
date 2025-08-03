#!/bin/bash

# Exit on errors
set -e

echo "Creating app.js..."
cat << 'EOF' > app.js
const http = require('http');

const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'text/html' });
  res.end(`<html><body style="background-color:black;"><h1 style="color:white;">Hello from Node.js!</h1></body></html>`);
});

server.listen(3000, () => {
  console.log('Node server running on port 3000');
});
EOF

echo "Creating package.json..."
cat << 'EOF' > package.json
{
  "name": "node-nginx-app",
  "version": "1.0.0",
  "main": "app.js",
  "scripts": {
    "start": "node app.js"
  }
}
EOF

echo "Creating nginx.conf..."
cat << 'EOF' > nginx.conf
server {
    listen 80;
    server_name localhost;

    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }

    error_log /var/log/nginx/error.log;
    access_log /var/log/nginx/access.log;
}
EOF

echo "Creating Dockerfile..."
cat << 'EOF' > Dockerfile
FROM node:20-slim

RUN apt-get update && apt-get install -y nginx && apt-get clean

WORKDIR /app

COPY app.js package.json ./
COPY nginx.conf /etc/nginx/sites-available/default
RUN ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default

RUN npm install

EXPOSE 80

CMD bash -c "nginx && npm start"
EOF

echo "✅ All files created successfully."
echo "You can now build the Docker image with:"
echo "  docker build -t node-nginx-app ."
echo "And run it with:"
echo "  docker run -d -p 2000:80 node-nginx-app"
