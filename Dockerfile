FROM node:20-alpine
COPY . /app
WORKDIR /app/2-relay-client-gateway
RUN npm install --omit=dev
ENV PORT=8080
EXPOSE 8080
CMD ["node", "bin/start-relay.js", "--host", "0.0.0.0", "--port", "8080"]
