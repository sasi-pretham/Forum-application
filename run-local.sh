#!/bin/bash
# Bash script to run the forum application locally

echo "Starting Forum Application..."

# Check if MySQL is running
if ! nc -z localhost 3306 2>/dev/null; then
    echo "MySQL is not running on port 3306"
    echo "Starting MySQL with Docker..."
    docker-compose up -d mysql
    sleep 5
fi

# Start backend in background
echo "Starting Backend..."
cd backend
mvn spring-boot:run &
BACKEND_PID=$!
cd ..

# Wait a bit for backend to start
sleep 10

# Start frontend
echo "Starting Frontend..."
cd frontend
npm start

# Cleanup on exit
trap "echo 'Stopping services...'; kill $BACKEND_PID; docker-compose stop; exit" INT TERM

