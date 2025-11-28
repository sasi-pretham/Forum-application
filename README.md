# Forum Fullstack Project (React + Spring Boot + MySQL)

This repository contains a complete Forum application with:
- React frontend (Vite) with authentication UI
- Spring Boot backend (REST APIs, JWT + Role-based auth)
- MySQL database
- Dockerfiles for frontend/backend
- Kubernetes manifests for deployment
- Ansible playbook for automation

## Features

- User registration and login with JWT authentication
- Create, view, and delete forum posts
- Role-based access control (Users and Admins)
- Secure API endpoints with JWT tokens
- Modern React UI with authentication flow

## Prerequisites

- Java 17 or higher
- Maven 3.6+
- Node.js 18+ and npm
- MySQL 8.0+ (or Docker)
- Docker Desktop (optional, for containerized deployment)

## Quick Start with Docker Compose

1. **Start Docker Desktop** (if using Docker)

2. **Start all services:**
   ```bash
   docker-compose up -d
   ```

3. **Access the application:**
   - Frontend: http://localhost
   - Backend API: http://localhost:8080/api

## Local Development Setup

### 1. Start MySQL Database

**Option A: Using Docker**
```bash
docker-compose up -d mysql
```

**Option B: Using Local MySQL**
- Install MySQL 8.0+
- Create database: `CREATE DATABASE forumdb;`
- Update `backend/src/main/resources/application.properties` if needed

### 2. Start Backend

```bash
cd backend
mvn spring-boot:run
```

Backend will run on http://localhost:8080

### 3. Start Frontend

```bash
cd frontend
npm install
npm start
```

Frontend will run on http://localhost:5173

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Posts (Requires Authentication)
- `GET /api/posts` - Get all posts
- `POST /api/posts` - Create new post (requires Bearer token)
- `DELETE /api/posts/{id}` - Delete post (requires Bearer token, only author or admin)

## Default Configuration

- Database: `forumdb` on `localhost:3306`
- MySQL Username: `root`
- MySQL Password: `root`
- Backend Port: `8080`
- Frontend Port: `5173` (dev) or `80` (Docker)

## Project Structure

```
forum_fullstack/
├── backend/              # Spring Boot application
│   ├── src/
│   │   ├── main/java/   # Java source code
│   │   └── resources/   # Configuration files
│   └── pom.xml          # Maven dependencies
├── frontend/            # React application
│   ├── src/             # React components
│   └── package.json     # npm dependencies
├── docker/              # Dockerfiles
├── k8s/                 # Kubernetes manifests
├── ansible/             # Ansible playbooks
└── docker-compose.yml   # Docker Compose configuration
```

## Development Notes

- JWT tokens are stored in localStorage
- Passwords are hashed using BCrypt
- Database schema is auto-generated on first run
- CORS is enabled for local development

## Troubleshooting

1. **MySQL Connection Error**: Ensure MySQL is running and accessible
2. **Port Already in Use**: Change ports in `application.properties` or `docker-compose.yml`
3. **Docker Issues**: Ensure Docker Desktop is running
4. **Maven Build Fails**: Ensure Java 17+ is installed and JAVA_HOME is set

## Production Deployment

For production deployment:
1. Update database credentials in `application.properties`
2. Change JWT secret in `application.properties`
3. Configure proper CORS origins in `SecurityConfig.java`
4. Use environment variables for sensitive data
5. Enable HTTPS
6. Review and update security settings
