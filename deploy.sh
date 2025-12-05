#!/bin/bash

echo "Starting Zabbix Monitoring Environment..."

# Create necessary directories
mkdir -p app1/html
mkdir -p zabbix-agent-config

# Create sample web content
cat > app1/html/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Application 1 - Web Server</title>
</head>
<body>
    <h1>Application 1 - Nginx Web Server</h1>
    <p>This is a sample web application being monitored by Zabbix.</p>
    <p>Server time: <span id="time"></span></p>
    
    <script>
        document.getElementById('time').textContent = new Date().toLocaleString();
    </script>
</body>
</html>
EOF

# Start the stack
docker-compose up -d

echo "Waiting for services to start..."
sleep 30

echo "Checking container status..."
docker ps

echo "
=== Zabbix Monitoring Environment Deployed ===

Access Points:
- Zabbix Web Interface: http://localhost:8080
  Default credentials: Admin / zabbix

- Application 1 (Nginx): http://localhost:8081
- Application 2 (PostgreSQL): Access via internal network

Containers:
- Zabbix Server: zabbix-server
- Zabbix Web: zabbix-web  
- Database: zabbix-db
- App1 Web Server: app1-webserver
- App1 Agent: zabbix-agent-app1
- App2 Database: app2-database
- App2 Agent: zabbix-agent-app2

Network: zabbix-net

To view logs: docker-compose logs -f
To stop: docker-compose down
"
