FROM node:24-alpine

WORKDIR /app

RUN npm install -g ai-humanizer-chinese-rewrite-plaintone-mcp@latest

ENTRYPOINT ["plaintone", "mcp"]
