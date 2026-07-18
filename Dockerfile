FROM node:18-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm ci
RUN mkdir -p node_modules

COPY src ./src

FROM node:18-alpine
WORKDIR /app
ENV NODE_ENV=production

COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder --chown=node:node /app/src ./src

USER node
EXPOSE 3000
CMD ["node", "src/index.js"]