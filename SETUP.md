# Setup and Run Instructions

## Current Status
✅ Frontend dependencies installed
✅ Backend code completed with JWT authentication
✅ All components implemented

## To Run the Application:

### Option 1: Using Docker Compose (Recommended)

1. **Start Docker Desktop** (if not already running)

2. **Start all services:**
   ```powershell
   docker-compose up -d
   ```

3. **Access:**
   - Frontend: http://localhost
   - Backend: http://localhost:8080/api

### Option 2: Local Development

#### Step 1: Start MySQL

**Option A: Using Docker (if Docker Desktop is running)**
```powershell
docker-compose up -d mysql
```

**Option B: Install and run MySQL locally**
- Download MySQL 8.0+ from https://dev.mysql.com/downloads/
- Install and start MySQL service
- Create database: `CREATE DATABASE forumdb;`
- Default credentials (root/root) are in `application.properties`

#### Step 2: Start Backend

**Prerequisites:** Install Java 17+ and Maven 3.6+

1. Download Maven from https://maven.apache.org/download.cgi
2. Extract and add to PATH, or use Maven wrapper if available
3. Run:
   ```powershell
   cd backend
   mvn spring-boot:run
   ```

Backend will start on http://localhost:8080

#### Step 3: Start Frontend

The frontend is already starting. If not running:

```powershell
cd frontend
npm start
```

Frontend will start on http://localhost:5173

## Quick Test

1. Open http://localhost:5173 (or http://localhost if using Docker)
2. Click "Register" and create an account
3. Login with your credentials
4. Create a forum post
5. Test deleting posts (only your own posts can be deleted)

## Troubleshooting

### Docker Desktop not running
- Start Docker Desktop application
- Wait for it to fully start
- Then run `docker-compose up -d`

### Maven not found
- Install Maven: https://maven.apache.org/download.cgi
- Add to PATH: Add `MAVEN_HOME/bin` to your system PATH
- Or use the Maven wrapper if available in the project

### MySQL connection error
- Ensure MySQL is running: `mysql -u root -p`
- Check port 3306 is not blocked
- Verify credentials in `application.properties`

### Port already in use
- Backend: Change `server.port` in `application.properties`
- Frontend: Change port in `vite.config.js` or use `npm start -- --port 3001`

## What's Implemented

✅ User registration and login
✅ JWT token-based authentication
✅ Create, read, delete forum posts
✅ Role-based access control
✅ Secure API endpoints
✅ Modern React UI with authentication flow
✅ CORS configuration
✅ Password encryption (BCrypt)

