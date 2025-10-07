# Stage 1 — Build React app
FROM node:18-alpine AS builder
WORKDIR /app

# Copy dependency files
COPY package*.json ./
RUN npm install

# Copy source code and build
COPY . .
RUN npm run build

# Stage 2 — Serve app with Nginx
FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/*

# Copy build output from React
COPY --from=builder /app/build /usr/share/nginx/html

# Expose port 80 and start nginx
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
