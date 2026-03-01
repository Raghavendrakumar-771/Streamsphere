# StreamSphere Backend Dockerfile
# Multi-stage build for optimized production image

# Stage 1: Build stage
FROM maven:3.9.9-eclipse-temurin-17 AS build

# Set working directory
WORKDIR /app

# Copy pom.xml and download dependencies (for better caching)
COPY ../streamsphere-backend/pom.xml ./
RUN mvn dependency:go-offline -B

# Copy source code
COPY ../streamsphere-backend/src ./src

# Build the application
RUN mvn clean package -DskipTests

# Stage 2: Runtime stage
FROM eclipse-temurin:17-jre-alpine

# Set working directory
WORKDIR /app

# Create non-root user for security
RUN addgroup -g 1001 -S streamsphere && \
    adduser -S streamsphere -u 1001

# Copy the built jar from build stage
COPY --from=build /app/target/*.jar app.jar

# Create directories for media files
RUN mkdir -p /app/media/movies /app/media/shows /app/media/thumbnails

# Change ownership to non-root user
RUN chown -R streamsphere:streamsphere /app

# Switch to non-root user
USER streamsphere

# Expose port 8081 (as configured in application.properties)
EXPOSE 8081

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=30s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:8081/actuator/health || exit 1

# Set JVM options for containerized environment
ENV JAVA_OPTS="-Xmx512m -Xms256m -XX:+UseContainerSupport -XX:MaxRAMPercentage=75.0"

# Run the application
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]