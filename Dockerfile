FROM node:24-alpine

WORKDIR /app

RUN npm install -g tender-bid-checker-bidmatch-mcp@latest

ENTRYPOINT ["bidmatch", "mcp"]
