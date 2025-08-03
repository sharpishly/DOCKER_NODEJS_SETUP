FROM node:20-slim

WORKDIR /app

COPY app.js package.json ./

RUN npm install

EXPOSE 3000

CMD ["npm", "start"]
