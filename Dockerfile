FROM node:20-alpine AS builder

WORKDIR /app

# Cập nhật hệ thống và cài đặt dependencies
COPY package*.json ./
RUN apk update && apk upgrade --no-cache && \
    npm ci --production && \
    npm audit fix --force

# Copy source và build
COPY . .
RUN npm run build

# Loại bỏ cache và files không cần thiết
RUN rm -rf /root/.npm && \
    rm -rf /var/cache/apk/*

EXPOSE 3000
CMD ["npm", "run", "start"]