FROM node:20-slim

RUN apt-get update && apt-get install -y nginx && apt-get clean

WORKDIR /app

COPY app.js package.json ./
COPY nginx.conf /etc/nginx/sites-available/default
RUN ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default

RUN npm install

EXPOSE 80

CMD bash -c "nginx && npm start"
