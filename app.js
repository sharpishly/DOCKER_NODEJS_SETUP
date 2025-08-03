const http = require('http');

const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'text/html' });
  res.end(`<html><body style="background-color:black;"><h1 style="color:white;">Hello from Node.js on port 3000!</h1></body></html>`);
});

server.listen(3000, () => {
  console.log('Node server running on port 3000');
});
