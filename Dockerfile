FROM node:22-alpine AS build

WORKDIR /app

# Copier les sources du projet
COPY . .

# Installer les dépendances puis compiler l'application Angular
RUN npm install

RUN npm run build

FROM nginx:1.31.3-alpine

WORKDIR /app

# Copier la conf nginx
COPY ./nginx/nginx.conf /etc/nginx/nginx.conf

# Copier les fichiers compilés
COPY --from=build /app/dist/olympic-games-starter/browser/ /app/

