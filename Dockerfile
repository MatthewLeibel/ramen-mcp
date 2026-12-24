# For MCP directories that run servers in a container (Glama and others). People use npx; see README.md.
FROM node:22-alpine
WORKDIR /app
COPY package.json ./
COPY bin ./bin
# not as root (14 Nov 2026 security scan)
USER node
ENTRYPOINT ["node", "bin/ramen-mcp.js"]
