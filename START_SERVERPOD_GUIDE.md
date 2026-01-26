# How to Start the Serverpod Server

## Prerequisites

The Serverpod server requires:
1. **PostgreSQL Database** (running on port 8090)
2. **Redis** (optional, running on port 8091)
3. **Dart SDK** (already installed)

## Method 1: Using Docker (Recommended)

### Step 1: Start Database Services
```bash
# Navigate to the server directory
cd letscook_server/letscook_server_server

# Start PostgreSQL and Redis using Docker Compose
docker-compose up -d postgres redis
```

### Step 2: Verify Database is Running
```bash
# Check if containers are running
docker ps

# You should see:
# - postgres container on port 8090
# - redis container on port 8091
```

### Step 3: Install Dependencies
```bash
# Install Dart dependencies
dart pub get
```

### Step 4: Run Database Migrations
```bash
# Apply database migrations
dart bin/main.dart --apply-migrations
```

### Step 5: Start the Server
```bash
# Start the Serverpod server
dart bin/main.dart
```

## Method 2: Manual Database Setup (Alternative)

If you don't have Docker, you can install PostgreSQL manually:

### Step 1: Install PostgreSQL
- **Windows**: Download from https://www.postgresql.org/download/windows/
- **macOS**: `brew install postgresql`
- **Linux**: `sudo apt-get install postgresql`

### Step 2: Create Database
```sql
-- Connect to PostgreSQL as superuser
psql -U postgres

-- Create database
CREATE DATABASE letscook_server;

-- Create user (optional)
CREATE USER letscook_user WITH PASSWORD '9F35gZZrupj96TiprYRy5qSyAO4dJbQb';
GRANT ALL PRIVILEGES ON DATABASE letscook_server TO letscook_user;
```

### Step 3: Update Configuration
Edit `config/development.yaml` to match your PostgreSQL setup:
```yaml
database:
  host: localhost
  port: 5432  # Default PostgreSQL port
  name: letscook_server
  user: postgres
```

### Step 4: Start Server
```bash
cd letscook_server/letscook_server_server
dart pub get
dart bin/main.dart --apply-migrations
dart bin/main.dart
```

## Expected Output

When the server starts successfully, you should see:
```
SERVER letscook_server_server running on http://localhost:8080/
INSIGHTS SERVER running on http://localhost:8081/
WEB SERVER running on http://localhost:8082/
```

## Troubleshooting

### Database Connection Issues
```bash
# Check if PostgreSQL is running
docker ps | grep postgres

# Check database logs
docker logs letscook_server_server-postgres-1
```

### Port Conflicts
If ports 8080, 8081, or 8090 are in use:
```bash
# Check what's using the ports
netstat -an | findstr :8080
netstat -an | findstr :8090

# Kill processes if needed
taskkill /PID <process_id> /F
```

### Migration Issues
```bash
# Reset database (WARNING: This deletes all data)
docker-compose down -v
docker-compose up -d postgres redis
dart bin/main.dart --apply-migrations
```

## Quick Start Commands

```bash
# 1. Navigate to server directory
cd letscook_server/letscook_server_server

# 2. Start database services
docker-compose up -d postgres redis

# 3. Install dependencies and start server
dart pub get
dart bin/main.dart --apply-migrations
dart bin/main.dart
```

## Testing the Server

Once running, test the server:
```bash
# Test API endpoint
curl http://localhost:8080/

# Test health check
curl http://localhost:8080/health
```

## Stopping the Server

```bash
# Stop the Dart server (Ctrl+C in terminal)

# Stop Docker services
docker-compose down

# Stop and remove volumes (deletes data)
docker-compose down -v
```