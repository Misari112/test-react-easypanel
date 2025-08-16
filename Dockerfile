# Etapa 1: Build de la app con Vite
FROM node:18 AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# Etapa 2: Servir con Nginx
FROM nginx:alpine

# Copiar el build de Vite a Nginx
COPY --from=build /app/dist /usr/share/nginx/html

# Configuración opcional de Nginx (para SPA con React Router)
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
