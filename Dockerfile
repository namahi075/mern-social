FROM node:18
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

ENV NODE_OPTIONS=--openssl-legacy-provider
ENV PORT=3000
EXPOSE 3000

CMD ["sh", "-c", "npm run development || npm start"]
