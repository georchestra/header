FROM --platform=$BUILDPLATFORM node:22-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx/nginx-unprivileged:1.31.11-alpine-slim
COPY nginx/ /etc/nginx/conf.d/
COPY --from=builder /app/dist/assets/header.js /srv/config/header.js
