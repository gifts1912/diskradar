FROM node:24-slim
RUN npm install -g --ignore-scripts diskradar-mcp@0.1.1
CMD ["diskradar-mcp", "mcp"]
