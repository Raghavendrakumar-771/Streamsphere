# StreamSphere - Movie & TV Show Streaming Platform

A full-stack web application for streaming movies and TV shows, built with React frontend and Spring Boot backend.

## Project Structure

This project is organized into two separate applications:

```
jobportal/
├── streamsphere-frontend/    # React + Vite frontend application
│   ├── src/                 # React components and logic
│   ├── public/             # Static assets (videos, thumbnails)
│   ├── package.json        # Frontend dependencies
│   └── README.md           # Frontend documentation
├── streamsphere-backend/    # Spring Boot backend API
│   ├── src/                # Java source code
│   ├── pom.xml            # Backend dependencies
│   └── README.md          # Backend documentation
└── README.md              # This file
```

## Quick Start

### Option 1: Run Both Services Simultaneously

1. **Start Backend** (Terminal 1):
   ```bash
   cd streamsphere-backend
   ./mvnw spring-boot:run
   ```
   Backend will run on `http://localhost:8080`

2. **Start Frontend** (Terminal 2):
   ```bash
   cd streamsphere-frontend
   npm install
   npm run dev
   ```
   Frontend will run on `http://localhost:5173`

### Option 2: Use the Batch Files (Windows)

1. **Start Backend**:
   ```bash
   cd streamsphere-backend
   start-backend.bat
   ```

2. **Start Frontend**:
   ```bash
   cd streamsphere-frontend
   npm run dev
   ```

## Features

### Frontend Features
- 🎬 Movie catalog and streaming
- 📺 TV show browsing
- 🔍 Search functionality
- 👤 User authentication UI
- 📱 Responsive design
- 🎨 Modern UI with CSS3

### Backend Features
- 🔐 JWT-based authentication
- 🗄️ RESTful API design
- 📊 Movie and show management
- 🔒 Spring Security integration
- 🌐 CORS configuration
- 📁 Media file serving

## Technology Stack

### Frontend
- React 18
- Vite (Build tool)
- React Router DOM
- CSS3
- ESLint

### Backend
- Spring Boot 3.3.4
- Spring Security
- Spring Data JPA
- H2 Database
- Maven
- Java 17

## Development Workflow

1. **Backend Development**: Work in `streamsphere-backend/`
   - Modify Java files in `src/main/java/`
   - Update database models in `entity/`
   - Add API endpoints in `controller/`

2. **Frontend Development**: Work in `streamsphere-frontend/`
   - Modify React components in `src/`
   - Update styles in CSS files
   - Add new routes and pages

3. **Integration**: Both services communicate via REST API
   - Frontend makes HTTP requests to `http://localhost:8080`
   - Backend serves API responses and static media files

## Media Assets

Videos and thumbnails are stored in:
- `streamsphere-frontend/public/movies/` - Movie files
- `streamsphere-frontend/public/Shows/` - TV show files  
- `streamsphere-frontend/public/thumbnails/` - Preview images

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make changes in the appropriate directory (frontend or backend)
4. Test both services together
5. Submit a pull request

## License

This project is licensed under the MIT License.
