# Build stage (supported Node LTS)
FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-fund
COPY . .
RUN npx webpack --mode production

# Runtime stage: static files served by non-root nginx
FROM nginxinc/nginx-unprivileged:1.25.5-alpine
COPY --from=build /app/index.html /app/index.js /usr/share/nginx/html/
USER 101
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 CMD wget -q --spider http://127.0.0.1:8080/ || exit 1
