FROM node:26.3.0-alpine3.24

RUN node --version
RUN npm --version

RUN apk update && apk upgrade && \
    apk --no-cache add g++ gcc libgcc libstdc++ linux-headers make bash git openssh

RUN npm install -g pnpm

RUN pnpm --version

RUN npm install node-gyp -g

RUN npm install mocha -g

RUN npm install typescript -g
