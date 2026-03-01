# StreamSphere Frontend Dockerfile
# Multi-stage build for optimized production image

# Stage 1: Build stage
FROM node:18-alpine AS build

# Set working directory
WORKDIR /app

# Copy package files
COPY ../streamsphere-frontend/package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy source code
COPY ../streamsphere-frontend/ .

# Build the application
RUN npm run build

# Stage 2: Production stage with Nginx
FROM nginx:alpine AS production

# Copy custom nginx configuration
COPY <<EOF /etc/nginx/conf.d/default.conf
server {
    listen 80;
    server_name localhost;
    root /usr/share/nginx/html;
    index index.html;

    # Handle React Router
    location / {
        try_files \$uri \$uri/ /index.html;
    }

    # API proxy to backend
    location /api/ {
        proxy_pass http://backend:8081/;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }

    # Serve media files
    location /media/ {
        alias /usr/share/nginx/html/;
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
    
    # Gzip compression
    gzip on;
    gzip_vary on;
    gzip_types
        text/plain
        text/css
        text/js
        text/xml
        text/javascript
        application/javascript
        application/json
        application/xml+rss;
}
EOF

# Copy built application from build stage
COPY --from=build /app/dist /usr/share/nginx/html

# Copy media files (movies, shows, thumbnails)
COPY ../streamsphere-frontend/public/movies /usr/share/nginx/html/movies
COPY ../streamsphere-frontend/public/Shows /usr/share/nginx/html/shows
COPY ../streamsphere-frontend/public/thumbnails /usr/share/nginx/html/thumbnails

# Create non-root user for security
RUN addgroup -g 1001 -S streamsphere && \
    adduser -S streamsphere -u 1001 && \
    chown -R streamsphere:streamsphere /usr/share/nginx/html && \
    chown -R streamsphere:streamsphere /var/cache/nginx && \
    chown -R streamsphere:streamsphere /var/log/nginx && \
    chown -R streamsphere:streamsphere /etc/nginx/conf.d && \
    touch /var/run/nginx.pid && \
    chown -R streamsphere:streamsphere /var/run/nginx.pid

# Switch to non-root user
USER streamsphere

# Expose port 80
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost/ || exit 1

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]