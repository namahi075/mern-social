FROM node:18
WORKDIR /app
COPY package*.json ./
RUN npm install 
COPY . .
ENV NODE_OPTIONS=--openssl-legacy-provider
ENV PORT=8081
EXPOSE 8081
CMD ["npm", "start"]
