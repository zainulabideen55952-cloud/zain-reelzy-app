FROM node:20-alpine
WORKDIR /app
COPY reelzy-backend/package.json reelzy-backend/package-lock.json ./
RUN npm ci --omit=dev
COPY reelzy-backend/ ./
ENV NODE_ENV=production
EXPOSE 3000
CMD ["npm", "start"]
