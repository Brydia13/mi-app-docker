FROM node:20-alpine

WORKDIR /app

COPY .yarnrc.yml package.json ./
RUN corepack enable && yarn install

COPY . .

EXPOSE 3000

CMD ["node", "server.js"]
