# 🐳 StreamSphere Docker Deployment Guide

This directory contains all the Docker configuration files needed to deploy StreamSphere as a complete containerized application.

## 📁 Directory Structure

```
docker/
├── backend.Dockerfile          # Backend Spring Boot container
├── frontend.Dockerfile         # Frontend React + Nginx container
├── docker-compose.yml         # Complete orchestration configuration
├── application-docker.properties  # Production backend configuration
├── backend.dockerignore        # Backend build exclusions
├── frontend.dockerignore       # Frontend build exclusions
├── deploy.sh                   # Linux/Mac deployment script
├── deploy.bat                  # Windows deployment script
└── README.md                   # This file
```

## 🚀 Quick Start

### Prerequisites
- Docker Desktop installed and running
- Docker Compose installed
- At least 4GB RAM available
- Ports 80, 3000, 5432, 8080, 8081 available

### Option 1: Use Deployment Scripts

**Windows:**
```cmd
cd docker
deploy.bat
```

**Linux/Mac:**
```bash
cd docker
chmod +x deploy.sh
./deploy.sh
```

### Option 2: Manual Docker Compose

```bash
cd docker
docker-compose up -d
```

## 🌐 Access URLs

After successful deployment:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8081
- **Database**: localhost:5432
- **Adminer** (Database UI): http://localhost:8080

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │    Backend      │    │   Database      │
│   (React +      │────│  (Spring Boot)  │────│  (PostgreSQL)   │
│    Nginx)       │    │                 │    │                 │
│   Port: 80      │    │   Port: 8081    │    │   Port: 5432    │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 🔧 Configuration

### Environment Variables

The following environment variables can be customized in `docker-compose.yml`:

#### Database
- `POSTGRES_DB`: Database name (default: streamsphere)
- `POSTGRES_USER`: Database user (default: streamsphere)
- `POSTGRES_PASSWORD`: Database password (default: streamsphere123)

#### Backend
- `SPRING_DATASOURCE_URL`: Database connection URL
- `CORS_ALLOWED_ORIGINS`: Allowed frontend origins
- `SPRING_SERVLET_MULTIPART_MAX_FILE_SIZE`: Max upload size

#### Frontend
- `VITE_API_BASE_URL`: Backend API URL
- `VITE_APP_NAME`: Application name

## 📦 Services

### Frontend Service
- **Base Image**: nginx:alpine
- **Build**: Multi-stage (Node.js build + Nginx serve)
- **Features**: 
  - React production build
  - Nginx reverse proxy to backend
  - Media file serving
  - Gzip compression
  - Security headers

### Backend Service
- **Base Image**: eclipse-temurin:17-jre-alpine
- **Build**: Multi-stage (Maven build + JRE runtime)
- **Features**:
  - Spring Boot application
  - PostgreSQL database connection
  - Media file storage
  - Health checks
  - Non-root user security

### Database Service
- **Image**: postgres:15-alpine
- **Features**:
  - Persistent data storage
  - Health checks
  - Initialization scripts support

### Adminer Service (Optional)
- **Image**: adminer:latest
- **Purpose**: Database management UI
- **Activation**: Use `--profile tools` flag

## 🛠️ Development vs Production

### Development
```bash
# Start with hot reload and development tools
docker-compose --profile tools up -d
```

### Production
```bash
# Start optimized production containers
docker-compose up -d
```

## 📊 Monitoring & Logs

### View Container Status
```bash
docker-compose ps
```

### View Logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f database
```

### Monitor Resources
```bash
docker stats
```

## 🔄 Common Operations

### Update Application
```bash
# Rebuild and restart
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Scale Services
```bash
# Scale backend to 3 instances
docker-compose up -d --scale backend=3
```

### Database Backup
```bash
docker exec streamsphere-db pg_dump -U streamsphere streamsphere > backup.sql
```

### Database Restore
```bash
docker exec -i streamsphere-db psql -U streamsphere streamsphere < backup.sql
```

## 🧹 Cleanup

### Stop All Services
```bash
docker-compose down
```

### Remove Everything (including volumes)
```bash
docker-compose down -v --rmi all --remove-orphans
docker system prune -f
```

## 🔧 Troubleshooting

### Common Issues

1. **Port Already in Use**
   ```bash
   # Find process using port
   netstat -tulpn | grep :8081
   # Kill process or change port in docker-compose.yml
   ```

2. **Database Connection Failed**
   ```bash
   # Check database health
   docker-compose logs database
   # Restart database service
   docker-compose restart database
   ```

3. **Frontend Can't Reach Backend**
   - Check CORS configuration in backend
   - Verify network connectivity between containers
   - Check backend health endpoint

4. **Build Failures**
   ```bash
   # Clear Docker cache and rebuild
   docker system prune -f
   docker-compose build --no-cache
   ```

### Health Checks

All services include health checks:
- **Backend**: `/actuator/health`
- **Frontend**: HTTP GET to `/`
- **Database**: `pg_isready` command

## 🌟 Advanced Features

### Custom Network
Services communicate via a custom bridge network (`streamsphere-network`) with subnet `172.20.0.0/16`.

### Volume Management
- `postgres_data`: Database persistence
- `media_files`: Shared media storage between services

### Security Features
- Non-root users in all containers
- Security headers in Nginx
- Environment-based configuration
- Network isolation

## 📝 Notes

1. **Media Files**: Large video files are shared between frontend and backend via Docker volumes
2. **Database**: Uses PostgreSQL for production instead of H2
3. **CORS**: Properly configured for container-to-container communication
4. **Health Checks**: All services include health monitoring
5. **Scaling**: Services can be horizontally scaled as needed

## 🤝 Contributing

To modify the Docker configuration:
1. Update the relevant Dockerfile or docker-compose.yml
2. Test changes locally
3. Update this documentation
4. Commit changes

## 📄 License

This Docker configuration is part of the StreamSphere project.