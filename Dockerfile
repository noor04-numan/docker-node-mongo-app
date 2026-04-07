FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY app ./app
COPY public ./public
COPY server.js .

CMD ["node", "server.js"]