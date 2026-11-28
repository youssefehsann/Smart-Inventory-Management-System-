FROM node:22-alpine AS build

WORKDIR /app

COPY . .

RUN npm ci

RUN npm run build -w @smart/web

FROM nginx:alpine

COPY --from=build /app/apps/web/dist /usr/share/nginx/html

COPY nginx/default.prod.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
