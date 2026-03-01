#!/bin/bash
# StreamSphere Docker Deployment Script for Linux/Mac

echo "🚀 StreamSphere Docker Deployment Script"
echo "========================================="

# Check if Docker and Docker Compose are installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Navigate to docker directory
cd "$(dirname "$0")"

echo "📁 Current directory: $(pwd)"

# Function to display menu
show_menu() {
    echo ""
    echo "Choose an option:"
    echo "1) 🏗️  Build and start all services"
    echo "2) 🚀 Start existing containers"
    echo "3) ⏹️  Stop all services"
    echo "4) 🔄 Restart all services"
    echo "5) 📊 Show container status"
    echo "6) 📋 Show logs"
    echo "7) 🧹 Clean up (remove containers, volumes, images)"
    echo "8) 🛠️  Start with database tools (Adminer)"
    echo "9) 📈 Monitor resources"
    echo "0) ❌ Exit"
}

# Function to build and start services
build_and_start() {
    echo "🏗️ Building and starting StreamSphere services..."
    docker-compose down --remove-orphans
    docker-compose build --no-cache
    docker-compose up -d
    show_status
}

# Function to start services
start_services() {
    echo "🚀 Starting StreamSphere services..."
    docker-compose up -d
    show_status
}

# Function to stop services
stop_services() {
    echo "⏹️ Stopping StreamSphere services..."
    docker-compose down
}

# Function to restart services
restart_services() {
    echo "🔄 Restarting StreamSphere services..."
    docker-compose restart
    show_status
}

# Function to show status
show_status() {
    echo "📊 Container Status:"
    docker-compose ps
    echo ""
    echo "🌐 Access URLs:"
    echo "   Frontend: http://localhost:3000"
    echo "   Backend API: http://localhost:8081"
    echo "   Database: localhost:5432"
    echo "   Adminer (if enabled): http://localhost:8080"
}

# Function to show logs
show_logs() {
    echo "📋 Recent logs:"
    docker-compose logs --tail=50 -f
}

# Function to clean up
cleanup() {
    echo "🧹 Cleaning up Docker resources..."
    read -p "This will remove all containers, volumes, and images. Continue? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        docker-compose down -v --rmi all --remove-orphans
        docker system prune -f
        echo "✅ Cleanup completed!"
    else
        echo "❌ Cleanup cancelled."
    fi
}

# Function to start with tools
start_with_tools() {
    echo "🛠️ Starting StreamSphere with database tools..."
    docker-compose --profile tools up -d
    show_status
}

# Function to monitor resources
monitor_resources() {
    echo "📈 Monitoring resources (Press Ctrl+C to stop):"
    docker stats
}

# Main loop
while true; do
    show_menu
    read -p "Enter your choice: " choice
    
    case $choice in
        1) build_and_start ;;
        2) start_services ;;
        3) stop_services ;;
        4) restart_services ;;
        5) show_status ;;
        6) show_logs ;;
        7) cleanup ;;
        8) start_with_tools ;;
        9) monitor_resources ;;
        0) echo "👋 Goodbye!"; exit 0 ;;
        *) echo "❌ Invalid option. Please try again." ;;
    esac
done