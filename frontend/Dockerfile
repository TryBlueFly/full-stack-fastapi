# Stage 0, "build-stage", based on Node.js, to build and compile the frontend
FROM node:20 AS build-stage

WORKDIR /frontend_app

COPY package*.json /frontend_app/

RUN npm install

COPY ./ /frontend_app/

ARG VITE_API_URL=http://localhost:8000

RUN npm run build


# Stage 1, based on Nginx, to have only the compiled frontend_app, ready for production with Nginx
FROM nginx:1

COPY --from=build-stage /frontend_app/dist/ /usr/share/nginx/html

COPY ./nginx.conf /etc/nginx/conf.d/default.conf
COPY ./nginx-backend-not-found.conf /etc/nginx/extra-conf.d/backend-not-found.conf
