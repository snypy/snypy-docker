# https://hub.docker.com/_/node
FROM --platform=$BUILDPLATFORM node:24 AS build
ARG GIT_HASH="master"
WORKDIR /usr/src/app
RUN apt-get update && apt-get install git -y
RUN git clone https://github.com/snypy/snypy-frontend .
RUN git checkout $GIT_HASH
RUN npm ci --legacy-peer-deps
RUN npm run build

# https://hub.docker.com/_/nginx
FROM nginx:stable-alpine
COPY --from=build /usr/src/app/dist /usr/share/nginx/html
COPY default.conf /etc/nginx/conf.d/default.conf
COPY entrypoint.sh entrypoint.sh
CMD ["sh", "entrypoint.sh"]
