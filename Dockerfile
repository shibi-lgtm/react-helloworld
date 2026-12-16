# Build stage (webpack 1 / babel 6 need an old Node runtime)
FROM node:14.21.3-alpine3.17 AS build
WORKDIR /app
COPY package.json ./
RUN npm install --no-audit --no-fund
COPY . .
RUN npx webpack

# Runtime stage: static files served by non-root nginx
FROM nginxinc/nginx-unprivileged:1.25.5-alpine
COPY --from=build /app/index.html /app/index.js /usr/share/nginx/html/
USER 101
EXPOSE 8080
