FROM node:20-alpine as build
WORKDIR /app
COPY package*.json .
RUN npm install
COPY . .
RUN npm run build


FROM nginx:alpine
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

RUN chown appuser:appgroup /usr/share/nginx/html \
                           /var/cache/nginx \
                           /var/run \
                           /var/log/nginx

USER appuser

EXPOSE 80
