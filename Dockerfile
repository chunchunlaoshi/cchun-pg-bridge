FROM node:20-alpine
RUN apk add --no-cache socat
COPY . /app
WORKDIR /app/2-relay-client-gateway
RUN npm install --omit=dev
EXPOSE 18802
CMD ["sh", "-c", "node bin/start-relay.js & exec socat TCP-LISTEN:18802,bind=0.0.0.0,fork,reuseaddr TCP:127.0.0.1:8080"]
