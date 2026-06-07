# ── Stage 1: Build Angular ────────────────────────────────────────
FROM node:22-alpine AS build

WORKDIR /app
COPY package*.json ./
RUN npm ci --legacy-peer-deps

COPY . .
RUN npm run build -- --configuration=production

# ── Stage 2: Serve con Nginx ──────────────────────────────────────
FROM nginx:alpine

# Copia el build de Angular
COPY --from=build /app/dist/frontend/browser /usr/share/nginx/html

# Config Nginx para SPA (redirige todo a index.html)
RUN echo 'server { \
    listen 80; \
    root /usr/share/nginx/html; \
    index index.html; \
    location / { \
        try_files $uri $uri/ /index.html; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80
