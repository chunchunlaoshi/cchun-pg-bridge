FROM node:20-alpine
RUN apk add --no-cache socat
COPY . /app
WORKDIR /app/2-relay-client-gateway
RUN npm install --omit=dev
EXPOSE 8080
CMD ["sh", "-c", "PORT=18802 node bin/start-relay.js --host 127.0.0.1 --port 18802 & exec socat TCP-LISTEN:8080,bind=0.0.0.0,fork,reuseaddr TCP:127.0.0.1:18802"]
