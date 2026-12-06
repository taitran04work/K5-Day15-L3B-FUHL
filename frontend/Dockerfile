# Build context: ./frontend (used by Railway when Root Directory is /frontend)
FROM node:24-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
RUN npm run build

FROM nginx:1.27-alpine
COPY --from=build /app/dist /usr/share/nginx/html
COPY nginx.conf.template /etc/nginx/default.conf.template
COPY docker-entrypoint.d/15-render-nginx.sh /docker-entrypoint.d/15-render-nginx.sh
RUN sed -i 's/\r$//' /docker-entrypoint.d/15-render-nginx.sh \
    && chmod +x /docker-entrypoint.d/15-render-nginx.sh
EXPOSE 80
