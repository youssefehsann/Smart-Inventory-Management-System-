FROM node:22-alpine AS build
WORKDIR /app
COPY . .
RUN npm ci
RUN npm run build -w @smart/common && npm run build -w @smart/api-gateway
RUN npm prune --omit=dev
FROM node:22-alpine
WORKDIR /app
COPY --from=build /app .
ENV NODE_ENV=production
ENV PORT=4000
EXPOSE 4000
CMD ["node", "-r", "dotenv/config", "services/api-gateway/dist/main.js"]
