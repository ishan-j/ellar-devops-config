FROM node:18-alpine
WORKDIR /app
COPY backend-src/package*.json ./
RUN npm install --production
COPY backend-src/ .
EXPOSE 5000
CMD ["node", "index.js"]
