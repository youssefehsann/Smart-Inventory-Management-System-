FROM node:22-alpine AS build
WORKDIR /app
COPY . .
RUN npm ci
RUN npm run build -w @smart/common && npm run build -w @smart/notification-service
RUN npm prune --omit=dev
FROM node:22-alpine
WORKDIR /app
COPY --from=build /app .
ENV NODE_ENV=production
ENV PORT=4004
EXPOSE 4004
CMD ["node", "-r", "dotenv/config", "services/notification-service/dist/main.js"]
