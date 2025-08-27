. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend
pkill -f vite
sleep 5 && ps aux | grep vite
npm run dev -- --host 0.0.0.0
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
pwd
ls -la
cd telemetry_boe_frontend && ls -la
cat package.json
ls node_modules
npm install
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash - && sudo apt-get install -y nodejs
node --version && npm --version
npm install
sleep 3 && curl -s http://localhost:5173 | head -20
ps aux | grep vite
npm run dev
ls
cd ls
cd telemetry_boe_
ls
cd telemetry_boe_frontend/
ls
npm run dev
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && ls -la
cat README.md
ls -la AmbV/
ls -la fetch_boe/
ls -la docker/
cat fetch_boe/.env
head -30 fetch_boe/api_server.py
head -30 fetch_boe/fetch_script.py
ls -la docker/fetchBoe/
cat docker/fetchBoe/Dockerfile
cat docker/fetchBoe/requirements.txt
find . -name "requirements.txt" -o -name "*.py" | head -10
ls -la | grep requirements
grep -r "^import\|^from" fetch_boe/ | grep -v "__pycache__" | sort | uniq
echo -e "fastapi\nuvicorn\npymavlink\npaho-mqtt\npython-dotenv\npydantic\npython-nmap\ncolorama" > requirements.txt
pip install -r requirements.txt
apt update && apt install -y python3 python3-pip python3-venv
pip3 install -r requirements.txt
python3 -m venv venv
source venv/bin/activate && pip install -r requirements.txt
apt install -y mosquitto mosquitto-clients
echo -e "listener 1883\nlistener 9001\nprotocol websockets" > /etc/mosquitto/conf.d/websockets.conf
systemctl restart mosquitto
cd fetch_boe && python3 -m py_compile api_server.py
sleep 5 && ps aux | grep python
ls
cd telemetry_boe_backend/
docker/
Docker
docker
ls
ls telemetry_boe_backend/
ls
git
ls
cd telemetry_boe_frontend/
npm run dev -- --host 0.0.0.0
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend
source venv/bin/activate
sleep 3 && curl -s http://localhost:8001/docs | head -10
ps aux | grep uvicorn
cd fetch_boe && uvicorn api_server:app --host 0.0.0.0 --port 8001
sleep 5 && curl -s http://localhost:8001/docs
ps aux | grep uvicorn
cat shared.py
cd .. && python3 -c "from fetch_boe.shared import *; print('Import successful')"
python3 -c "from fetch_boe import api_server; print('API server import successful')"
uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001
cd .. && source venv/bin/activate && cd fetch_boe && python3 api_server.py
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
npm run dev
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ip route show
cd telemetry_boe_backend/fetch_boe && cat .env
apt install -y openvpn wireguard
mkdir -p /etc/openvpn/client
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
npm run dev -- --host
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd fetch_boe && uvicorn api_server:app --host 0.0.0.0 --port 8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd .. && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root && ./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
chmod +x start_services.sh stop_services.sh
sleep 5 && ps aux | grep -E "(uvicorn|npm|vite)" | grep -v grep
curl -s -o /dev/null -w "%{http_code}" http://localhost:8001 && echo " - Backend API (8001)" && curl -s -o /dev/null -w "%{http_code}" http://localhost:5173 && echo " - Frontend (5173)"
./stop_services.sh
docker --version && docker-compose --version
apt update && apt install -y docker.io docker-compose
systemctl start docker && systemctl enable docker
sleep 10 && ps aux | grep -E "(uvicorn|npm|vite|docker)" | grep -v grep
docker ps
cd telemetry_boe_backend/docker/mqttTest && docker-compose up -d
netstat -tlnp | grep 1883
ss -tlnp | grep 1883
kill 115417 && sleep 2 && docker-compose up -d
sleep 5 && echo "=== DOCKER CONTAINERS ===" && docker ps && echo -e "\n=== PROCESSI ===" && ps aux | grep -E "(uvicorn|npm|vite)" | grep -v grep && echo -e "\n=== PORTE ===" && ss -tlnp | grep -E "(1883|9001|8001|5173)"
cd /root && ps aux | grep -E "(uvicorn|npm|vite)" | grep -v grep
sleep 5 && echo "=== STATO FINALE SERVIZI ===" && echo -e "\n1. MQTT Server:" && docker ps | grep mosquitto && echo -e "\n2. Backend API:" && curl -s -o /dev/null -w "HTTP %{http_code}" http://localhost:8001 && echo -e "\n3. Frontend:" && curl -s -o /dev/null -w "HTTP %{http_code}" http://localhost:5173 && echo -e "\n4. MQTT Porte:" && ss -tlnp | grep -E "(1883|9001)" && echo -e "\n5. Processi:" && ps aux | grep -E "(uvicorn|npm|vite)" | grep -v grep
./stop_services.sh
sleep 10 && echo "=== VERIFICA COMPLETA SERVIZI ===" && echo -e "\n1. MQTT Server:" && docker ps | grep mosquitto && echo -e "\n2. Backend API:" && curl -s -o /dev/null -w "HTTP %{http_code}" http://localhost:8001 && echo -e "\n3. Frontend:" && curl -s -o /dev/null -w "HTTP %{http_code}" http://localhost:5173 && echo -e "\n4. MQTT Porte:" && ss -tlnp | grep -E "(1883|9001)" && echo -e "\n5. Processi:" && ps aux | grep -E "(uvicorn|npm|vite)" | grep -v grep
./stop_services.sh
sleep 8 && echo "=== VERIFICA FRONTEND HOST ===" && ps aux | grep vite | grep -v grep && echo -e "\n=== VERIFICA PORTE ===" && ss -tlnp | grep 5173
echo "=== STATO COMPLETO SERVIZI ===" && echo -e "\n1. MQTT Server:" && docker ps | grep mosquitto && echo -e "\n2. Backend API:" && curl -s -o /dev/null -w "HTTP %{http_code}" http://localhost:8001 && echo -e "\n3. Frontend (localhost):" && curl -s -o /dev/null -w "HTTP %{http_code}" http://localhost:5173 && echo -e "\n4. Frontend (0.0.0.0):" && curl -s -o /dev/null -w "HTTP %{http_code}" http://0.0.0.0:5173 && echo -e "\n5. MQTT Porte:" && ss -tlnp | grep -E "(1883|9001)" && echo -e "\n6. Tutti i processi:" && ps aux | grep -E "(uvicorn|npm|vite)" | grep -v grep
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
ls
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ss -tlnp | grep 5173
ss -tlnp | grep -E "(5173|vite)"
sleep 5 && ps aux | grep -E "(vite|npm)" | grep -v grep
ss -tlnp | grep -E "(5173|vite)"
ss -tlnp | grep -E "(node|vite)" | grep LISTEN
ps aux | grep -E "(python|flask|django|uvicorn|gunicorn)" | grep -v grep
ss -tlnp | grep -E "(5000|8000|8080|3000|8001|8002)"
ps aux | grep -E "(api_server|fetch_boe)" | grep -v grep
find /root -name "*.sh" -path "*/telemetry_boe_backend/*" | head -10
ps aux | grep uvicorn | grep -v grep
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && source venv/bin/activate && cd fetch_boe && uvicorn api_server:app --host 0.0.0.0 --port 8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
sleep 5 && ps aux | grep -E "(uvicorn|api_server)" | grep -v grep
ss -tlnp | grep 8001
cd telemetry_boe_backend && source venv/bin/activate && cd fetch_boe && uvicorn api_server:app --host 0.0.0.0 --port 8001
sleep 5 && ss -tlnp | grep 8001
ps aux | grep uvicorn | grep -v grep
apt update && apt install -y nmap
which nmap && nmap --version | head -1
ps aux | grep uvicorn | grep -v grep
curl -s http://localhost:8001/scan | head -20
ss -tlnp | grep 8001
curl -s http://localhost:8001/docs
curl -s http://localhost:8001/isgoing
nmap -sn 127.0.0.1/24 2>&1 | head -5
ps aux | grep uvicorn | grep -v grep
curl -s http://localhost:8001/scan
mkdir -p /root/vpn
cd /root/vpn && pwd && ls -la
apt install -y openvpn easy-rsa
make-cadir pki
cd pki && ls -la
./easyrsa init-pki
./easyrsa build-ca nopass
./easyrsa gen-req server nopass
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
mkdir -p /root/vpn
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
sleep 10 && ip addr show tun0
ip route show
cd /root/vpn && ./fix_external_access.sh
curl -I http://165.227.133.135:5173
curl -I http://165.227.133.135:8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
openvpn --config buoystage.ovpn --auth-nocache
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
npm run dev
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
pkill -f "vite" && npm run dev
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s http://localhost:8001/health
curl -s http://localhost:8001/
curl -s http://localhost:8001/scan
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux | grep -E "(mosquitto|mqtt)" | grep -v grep
ss -tlnp | grep mosquitto
ss -tlnp | grep 9001
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://165.227.133.135:9001" > .env && echo "VITE_API_URL=http://165.227.133.135:8001" >> .env
pkill -f "uvicorn.*fetch_boe.api_server"
sleep 5 && ps aux | grep -E "(uvicorn|vite)" | grep -v grep
curl -s http://localhost:8001/scan
curl -H "Origin: http://165.227.133.135:5173" -H "Access-Control-Request-Method: GET" -H "Access-Control-Request-Headers: X-Requested-With" -X OPTIONS http://localhost:8001/scan
curl -s http://165.227.133.135:5173 | head -3
curl -s ifconfig.me
echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86:8001" >> .env
ss -tlnp | grep -E "(8001|9001)"
curl -s http://18.198.0.86:8001/scan
curl -s --connect-timeout 5 http://18.198.0.86:8001/scan || echo "Connection timeout"
ufw status
netstat -tlnp | grep -E "(8001|9001)"
ss -tlnp | grep -E "(8001|9001)"
pkill -f "uvicorn.*fetch_boe.api_server"
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86" >> .env
echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86" >> .env
sleep 3 && curl -s --connect-timeout 5 http://18.198.0.86/scan || echo "Connection timeout"
apt update && apt install -y nginx
pkill -f "uvicorn.*fetch_boe.api_server"
ln -s /etc/nginx/sites-available/telemetry /etc/nginx/sites-enabled/ && rm -f /etc/nginx/sites-enabled/default && nginx -t
systemctl restart nginx
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86/api" >> .env
echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86/api" >> .env
sleep 5 && curl -s http://18.198.0.86/api/scan
curl -s http://localhost/api/scan
curl -s --connect-timeout 10 http://18.198.0.86/api/scan
pkill -f "uvicorn.*fetch_boe.api_server"
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86:3000" >> .env
echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86:3000" >> .env
sleep 3 && curl -s --connect-timeout 5 http://18.198.0.86:3000/scan
pkill -f "uvicorn.*fetch_boe.api_server"
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86" >> .env
echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86" >> .env
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s ifconfig.me
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86:8001" >> .env
ps aux | grep uvicorn | grep -v grep
sleep 5 && ps aux | grep -E "(uvicorn|vite)" | grep -v grep
curl -s http://18.198.0.86:8001/scan
curl -s http://localhost:8001/scan
curl -s http://18.198.0.86:5173 | head -3
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001
ls
cd telemetry_boe_backend/
source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --log-level debug
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend && source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend && source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 80 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend && source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend && source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 3000 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend && source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 80 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend && source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
pkill -f "vite" && npm run dev -- --host
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
pkill -f "vite" && cd telemetry_boe_frontend && npm run dev -- --host
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
pkill -f "vite" && npm run dev -- --host
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s ifconfig.me
curl -s http://18.198.0.86:5173 | head -3
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run build
rmdir src/shared/hooks/mqtt
npm run build
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://localhost:9001" > .env && echo "VITE_API_URL=http://localhost:8001" >> .env
echo "VITE_MQTT_URL=ws://localhost:9001" > .env && echo "VITE_API_URL=http://localhost:8001" >> .env
cat .env
ps aux | grep vite
netstat -tlnp | grep vite
ss -tlnp | grep vite
curl -s http://localhost:5173 | head -10
cd telemetry_boe_frontend && ps aux | grep vite
ps aux | grep vite
ss -tlnp | grep node
ip addr show | grep "inet " | grep -v "127.0.0.1"
curl -s http://localhost:5173 | head -5
curl -s http://165.227.133.135:5173 | head -3
cd /root && ls -la | grep telemetry
ps aux | grep -E "(uvicorn|python.*backend|telemetry.*backend)" | grep -v grep
pkill -f "uvicorn.*fetch_boe.api_server"
ps aux | grep -E "(uvicorn|python.*backend)" | grep -v grep
cd telemetry_boe_backend
ls -la
ps aux | grep uvicorn | grep -v grep
source venv/bin/activate && python -c "import fetch_boe.api_server; print('Import successful')"
sleep 3 && ps aux | grep uvicorn | grep -v grep
sleep 5 && curl -s http://localhost:8001/health || echo "Backend not responding"
source venv/bin/activate && python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --log-level debug
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
echo "=== Test connessioni esterne ===" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001/scan && echo " (backend esterno)" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:5173 && echo " (frontend esterno)"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker ps | grep mosquitto
docker ps -a | grep mosquitto
cd telemetry_boe_backend/docker/mqttTest && docker-compose down && docker-compose up -d
cd /root && sleep 5 && echo "=== Test WebSocket dopo riavvio ===" && nc -z 104.248.102.136 9001 && echo "WebSocket OK" || echo "WebSocket non risponde"
echo "=== Test completo servizi ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend)" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (backend)" && echo "WebSocket: $(nc -z 104.248.102.136 9001 && echo 'OK' || echo 'FAIL')"
cd telemetry_boe_backend/docker/mqttTest && docker-compose logs mosquitto | tail -10
cd /root && echo "=== Test MQTT dall'esterno ===" && nc -z 104.248.102.136 1883 && echo "MQTT (1883): OK" || echo "MQTT (1883): FAIL" && nc -z 104.248.102.136 9001 && echo "MQTT WebSocket (9001): OK" || echo "MQTT WebSocket (9001): FAIL"
cat telemetry_boe_frontend/.env
ps aux | grep -E "(npm|vite|node)" | grep -v grep
pkill -f "npm.*dev" && pkill -f "vite" && pkill -f "node.*telemetry_boe_frontend"
sleep 10 && echo "=== Verifica frontend riavviato ===" && ps aux | grep -E "(npm|vite)" | grep -v grep && echo "=== Test connessioni ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend)" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (backend)"
echo "=== Test MQTT WebSocket ===" && nc -z 104.248.102.136 9001 && echo "WebSocket OK" || echo "WebSocket FAIL"
cd telemetry_boe_backend/docker/mqttTest && docker-compose ps && echo "=== Log MQTT recenti ===" && docker-compose logs --tail=5 mosquitto
cd /root && echo "=== Test client MQTT esterno ===" && timeout 5 mosquitto_pub -h 104.248.102.136 -p 1883 -t "test/connection" -m "test message" && echo "MQTT Publish: SUCCESS" || echo "MQTT Publish: FAILED"
echo "=== Verifica configurazione frontend ===" && grep -A 2 -B 2 "VITE_MQTT_URL" telemetry_boe_frontend/src/shared/hooks/MqttProvider.tsx
pkill -f "npm.*dev" && pkill -f "vite" && pkill -f "node.*telemetry_boe_frontend"
sleep 10 && echo "=== Frontend riavviato con debug ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend accessibile)"
echo "=== Verifica stato attuale ===" && ps aux | grep -E "(npm|vite)" | grep -v grep && echo "=== Test WebSocket ===" && curl -I -N -H "Connection: Upgrade" -H "Upgrade: websocket" -H "Sec-WebSocket-Version: 13" -H "Sec-WebSocket-Key: x3JJHMbDL1EzLkh9GBhXDw==" http://104.248.102.136:9001/ 2>&1 | head -5
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
echo "=== Test MQTT dall'esterno ===" && timeout 5 mosquitto_pub -h 104.248.102.136 -p 1883 -t "test/external" -m "test from external" && echo "SUCCESS" || echo "FAILED"
cd telemetry_boe_backend/docker/mqttTest && cat mosquitto/config/mosquitto.conf
docker-compose down && docker-compose up -d && sleep 3 && docker-compose ps
cd /root && echo "=== Test WebSocket dall'esterno ===" && nc -z 104.248.102.136 9001 && echo "WebSocket OK" || echo "WebSocket FAIL"
cd telemetry_boe_backend/docker/mqttTest && docker-compose down && docker-compose up -d && sleep 5 && docker-compose logs mosquitto | tail -10
docker-compose down && docker-compose up -d && sleep 5 && docker-compose logs mosquitto | tail -5
cd /root && echo "=== Test completo MQTT esterno ===" && timeout 5 mosquitto_pub -h 104.248.102.136 -p 1883 -t "test/external" -m "test message" && echo "MQTT Publish: SUCCESS" || echo "MQTT Publish: FAILED" && echo "WebSocket: $(nc -z 104.248.102.136 9001 && echo 'OK' || echo 'FAIL')"
echo "=== Stato servizi ===" && ps aux | grep -E "(npm|vite)" | grep -v grep && echo "=== Test frontend ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend)" && echo "=== Test backend ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (backend)"
echo "=== Test completo connettività esterna ===" && echo "1. Test MQTT TCP:" && timeout 5 mosquitto_pub -h 104.248.102.136 -p 1883 -t "test/connection" -m "test" && echo "SUCCESS" || echo "FAILED" && echo "2. Test WebSocket:" && timeout 5 wscat -c ws://104.248.102.136:9001 || echo "WebSocket test failed"
npm install -g wscat && echo "=== Test WebSocket con wscat ===" && timeout 5 wscat -c ws://104.248.102.136:9001 || echo "WebSocket connection failed"
cd telemetry_boe_backend/docker/mqttTest && docker-compose logs mosquitto | tail -20
docker-compose down && docker-compose up -d && sleep 5 && docker-compose logs mosquitto | tail -10
cd /root && echo "=== Test finale connettività esterna ===" && echo "1. MQTT TCP:" && timeout 3 mosquitto_pub -h 104.248.102.136 -p 1883 -t "test/external" -m "test message" && echo "SUCCESS" || echo "FAILED" && echo "2. WebSocket:" && timeout 3 wscat -c ws://104.248.102.136:9001 && echo "SUCCESS" || echo "FAILED"
echo "=== Stato servizi ===" && ps aux | grep -E "(npm|vite)" | grep -v grep && echo "=== Test frontend ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend)" && echo "=== Test backend ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (backend)" && echo "=== Test MQTT container ===" && docker ps | grep mosquitto
cat telemetry_boe_frontend/.env
pip install paho-mqtt && echo "=== Test MQTT WebSocket con Python ===" && python3 -c "
import paho.mqtt.client as mqtt
import time

def on_connect(client, userdata, flags, rc):
    print(f'Connected with result code {rc}')
    client.subscribe('test/#')

def on_message(client, userdata, msg):
    print(f'Received: {msg.topic} {msg.payload}')

client = mqtt.Client(transport='websockets')
client.on_connect = on_connect
client.on_message = on_message

try:
    client.connect('104.248.102.136', 9001, 60)
    client.loop_start()
    time.sleep(2)
    client.publish('test/python', 'Hello from Python MQTT WebSocket')
    time.sleep(2)
    client.loop_stop()
    client.disconnect()
    print('SUCCESS: MQTT WebSocket test completed')
except Exception as e:
    print(f'FAILED: {e}')
"
cd telemetry_boe_backend && source venv/bin/activate && pip install paho-mqtt && echo "=== Test MQTT WebSocket con Python ===" && python3 -c "
import paho.mqtt.client as mqtt
import time

def on_connect(client, userdata, flags, rc):
    print(f'Connected with result code {rc}')
    client.subscribe('test/#')

def on_message(client, userdata, msg):
    print(f'Received: {msg.topic} {msg.payload}')

client = mqtt.Client(transport='websockets')
client.on_connect = on_connect
client.on_message = on_message

try:
    client.connect('104.248.102.136', 9001, 60)
    client.loop_start()
    time.sleep(2)
    client.publish('test/python', 'Hello from Python MQTT WebSocket')
    time.sleep(2)
    client.loop_stop()
    client.disconnect()
    print('SUCCESS: MQTT WebSocket test completed')
except Exception as e:
    print(f'FAILED: {e}')
"
cd /root && echo "=== Log frontend ===" && ps aux | grep vite | grep -v grep
echo "=== Verifica aggiornamento frontend ===" && ps aux | grep vite | grep -v grep
cd telemetry_boe_backend/docker/mqttTest && docker-compose logs mosquitto | tail -5
cd /root && echo "=== Test MQTT WebSocket semplice ===" && timeout 10 wscat -c ws://104.248.102.136:9001 --execute "CONNECT" || echo "Test fallito"
echo "=== Test file HTML isolato ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173/mqtt-test.html && echo " (file test accessibile)"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
netstat -tlnp | grep -E "(8001|5173|9001|1883)"
ss -tlnp | grep -E "(8001|5173|9001|1883)"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
echo "=== Aggiornamento configurazione con IP corretto ===" && sed -i 's/104\.248\.102\.136/18.198.0.86/g' telemetry_boe_frontend/.env && cat telemetry_boe_frontend/.env
echo "=== Aggiornamento CORS backend ===" && sed -i 's/104\.248\.102\.136/18.198.0.86/g' telemetry_boe_backend/fetch_boe/api_server.py && grep -A 10 "allow_origins" telemetry_boe_backend/fetch_boe/api_server.py
sleep 15 && echo "=== Test finale con IP corretto ===" && echo "1. Frontend:" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:5173 && echo " (HTTP 200 = OK)" && echo "2. Backend:" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001/scan && echo " (HTTP 200 = OK)" && echo "3. MQTT:" && nc -z 18.198.0.86 1883 && echo " (Porta 1883 = OK)" || echo " (Porta 1883 = FAIL)" && echo "4. MQTT WebSocket:" && nc -z 18.198.0.86 9001 && echo " (Porta 9001 = OK)" || echo " (Porta 9001 = FAIL)"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend/docker/mqttTest && cat mosquitto/config/mosquitto.conf
docker-compose down && docker-compose up -d
cd /root && sleep 5 && echo "=== Test WebSocket dopo riavvio ===" && nc -z 104.248.102.136 9001 && echo "WebSocket OK" || echo "WebSocket non risponde"
cd telemetry_boe_backend/docker/mqttTest && docker-compose logs mosquitto | tail -10
cd /root && echo "=== Stato servizi attuali ===" && ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep
echo "=== Porte in ascolto ===" && ss -tlnp | grep -E "(8001|5173|1883|9001)"
echo "=== Test connessioni esterne ===" && echo "MQTT (1883):" && nc -z 104.248.102.136 1883 && echo "OK" || echo "FAIL" && echo "MQTT WebSocket (9001):" && nc -z 104.248.102.136 9001 && echo "OK" || echo "FAIL"
cd telemetry_boe_backend/docker/mqttTest && docker-compose logs mosquitto | tail -20
cd /root && echo "=== Configurazione frontend ===" && cat telemetry_boe_frontend/.env
sed -i 's/18\.198\.0\.86/104.248.102.136/g' telemetry_boe_frontend/.env
echo "=== Configurazione aggiornata ===" && cat telemetry_boe_frontend/.env
pkill -f "npm.*dev" && pkill -f "vite" && pkill -f "node.*telemetry_boe_frontend"
sleep 10 && echo "=== Test finale servizi ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend)" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (backend)" && echo "MQTT WebSocket: $(nc -z 104.248.102.136 9001 && echo 'OK' || echo 'FAIL')"
cd telemetry_boe_backend/docker/mqttTest && docker-compose ps
docker-compose logs mosquitto | tail -5
cd /root && echo "=== Test completo sistema ===" && echo "1. Frontend:" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (HTTP 200 = OK)" && echo "2. Backend:" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (HTTP 200 = OK)" && echo "3. MQTT:" && nc -z 104.248.102.136 1883 && echo " (Porta 1883 = OK)" || echo " (Porta 1883 = FAIL)" && echo "4. MQTT WebSocket:" && nc -z 104.248.102.136 9001 && echo " (Porta 9001 = OK)" || echo " (Porta 9001 = FAIL)"
echo "=== Test accesso esterno ===" && echo "IP pubblico del server:" && curl -s ifconfig.me && echo "" && echo "Test connessione esterna MQTT:" && nc -z 104.248.102.136 1883 && echo "MQTT (1883) accessibile" || echo "MQTT (1883) NON accessibile"
echo "=== Verifica IP pubblici ===" && echo "IP corrente del server:" && hostname -I && echo "" && echo "IP pubblico rilevato:" && curl -s ifconfig.me && echo "" && echo "Test connessione con IP corrente:" && nc -z 18.198.0.86 1883 && echo "MQTT (1883) accessibile con IP corrente" || echo "MQTT (1883) NON accessibile con IP corrente"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend/docker/mqttTest && docker-compose logs mosquitto | grep -E "(listener|Opening|websockets)"
cd telemetry_boe_backend/docker/mqttTest && docker-compose logs mosquitto
docker-compose logs mosquitto
cd /root && echo "=== Test WebSocket esterno ===" && nc -z 104.248.102.136 9001 && echo "WebSocket OK" || echo "WebSocket non risponde"
echo "=== Test connessione MQTT WebSocket completa ===" && curl -i -N -H "Connection: Upgrade" -H "Upgrade: websocket" -H "Sec-WebSocket-Version: 13" -H "Sec-WebSocket-Key: x3JJHMbDL1EzLkh9GBhXDw==" -H "Host: 104.248.102.136:9001" http://104.248.102.136:9001/ 2>&1 | head -5
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001/scan
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
sed -i 's/18\.198\.0\.86/104.248.102.136/g' telemetry_boe_frontend/.env
cat telemetry_boe_frontend/.env
./stop_services.sh
sleep 10 && echo "=== Verifica servizi con nuovo IP pubblico ===" && ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep && echo "=== Test connessioni con nuovo IP ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (backend esterno)" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend esterno)"
echo "=== Test MQTT WebSocket ===" && nc -z 104.248.102.136 9001 && echo "MQTT WebSocket OK" || echo "MQTT WebSocket non risponde"
echo "=== Verifica configurazione frontend ===" && grep -r "104.248.102.136" telemetry_boe_frontend/.env && echo "=== Porte in ascolto ===" && ss -tlnp | grep -E "(8001|5173|9001)"
cat telemetry_boe_frontend/.env
pkill -f "npm.*dev" && pkill -f "vite" && pkill -f "node.*telemetry_boe_frontend"
sleep 5 && echo "=== Verifica frontend riavviato ===" && ps aux | grep -E "(npm|vite|node)" | grep -v grep && echo "=== Test endpoint scan ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173
sleep 10 && echo "=== Test frontend ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend)" && echo "=== Test backend ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (backend scan)"
echo "=== Verifica configurazione frontend ===" && grep -A 5 -B 5 "VITE_API_URL" telemetry_boe_frontend/src/shared/hooks/useBoas.ts
./stop_services.sh
sleep 15 && echo "=== Verifica servizi riavviati ===" && ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep && echo "=== Test connessioni ===" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:5173 && echo " (frontend)" && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan && echo " (backend scan)" && nc -z 104.248.102.136 9001 && echo " (MQTT WebSocket OK)" || echo " (MQTT WebSocket non risponde)"
echo "=== Porte in ascolto ===" && ss -tlnp | grep -E "(8001|5173|9001|1883)" && echo "=== Configurazione finale ===" && echo "Frontend .env:" && cat telemetry_boe_frontend/.env
echo "=== Test WebSocket MQTT ===" && curl -i -N -H "Connection: Upgrade" -H "Upgrade: websocket" -H "Sec-WebSocket-Version: 13" -H "Sec-WebSocket-Key: x3JJHMbDL1EzLkh9GBhXDw==" http://104.248.102.136:9001/ 2>&1 | head -10
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker ps | grep mosquitto
curl -s ifconfig.me
sed -i 's/104\.248\.102\.136/18.198.0.86/g' telemetry_boe_frontend/.env
cat telemetry_boe_frontend/.env
echo "=== Test accesso esterno ===" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001/scan && echo " (backend)" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:5173 && echo " (frontend)" && nc -z 18.198.0.86 9001 && echo " (MQTT WebSocket OK)" || echo " (MQTT WebSocket non risponde)"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ls -la start_services.sh
sleep 5 && echo "=== Checking service status ===" && ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep && echo "=== Checking ports ===" && netstat -tlnp | grep -E "(8001|5173|1883|9001)" || ss -tlnp | grep -E "(8001|5173|1883|9001)"
ss -tlnp | grep 8001
echo "=== Testing services ===" && echo "Backend (port 8001):" && curl -s -o /dev/null -w "%{http_code}" http://localhost:8001 && echo "" && echo "Frontend (port 5173):" && curl -s -o /dev/null -w "%{http_code}" http://localhost:5173 && echo "" && echo "MQTT (port 1883):" && nc -z localhost 1883 && echo "OK" || echo "Not responding"
find telemetry_boe_frontend -name ".env*" -type f
cat telemetry_boe_frontend/.env
sed -i 's/18\.198\.0\.86/localhost/g' telemetry_boe_frontend/.env
cat telemetry_boe_frontend/.env
./stop_services.sh
sleep 10 && echo "=== Verifica servizi dopo riavvio ===" && ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep && echo "=== Verifica porte ===" && ss -tlnp | grep -E "(8001|5173|1883|9001)"
echo "=== Test connessioni ===" && echo "Backend (port 8001):" && curl -s -o /dev/null -w "%{http_code}" http://localhost:8001/scan && echo "" && echo "Frontend (port 5173):" && curl -s -o /dev/null -w "%{http_code}" http://localhost:5173 && echo "" && echo "MQTT WebSocket (port 9001):" && nc -z localhost 9001 && echo "OK" || echo "Not responding"
echo "=== Test CORS esterno ===" && curl -s -o /dev/null -w "%{http_code}" -H "Origin: http://165.227.133.135:5173" http://localhost:8001/scan && echo " (con header Origin esterno)"
sed -i 's/localhost/18.198.0.86/g' telemetry_boe_frontend/.env
cat telemetry_boe_frontend/.env
ufw status
./stop_services.sh
sleep 10 && echo "=== Verifica servizi con IP pubblico ===" && ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep && echo "=== Test connessioni esterne ===" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001/scan && echo " (backend esterno)" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:5173 && echo " (frontend esterno)"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
echo "=== Verifica stato servizi ===" && ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep | wc -l && echo "servizi attivi" && echo "=== Test connessioni ===" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:5173 && echo " (frontend)" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001/scan && echo " (backend)" && nc -z 18.198.0.86 9001 && echo " (MQTT WebSocket OK)" || echo " (MQTT WebSocket FAIL)"
echo "Test rapido:" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:5173 && echo " frontend" && nc -z 18.198.0.86 9001 && echo "MQTT WebSocket OK" || echo "MQTT WebSocket FAIL"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://localhost:9001" > .env && echo "VITE_API_URL=http://localhost:8001" >> .env
cd telemetry_boe_frontend && cat .env
cat .env
cd .. && ./stop_services.sh && sleep 3 && ./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s --connect-timeout 5 http://18.198.0.86:9001
curl -s --connect-timeout 5 http://18.198.0.86:8001
ss -tlnp | grep -E "(1883|9001|8001|5173|8081)"
ps aux | grep -E "(uvicorn|vite|node|docker)"
./start_services.sh
ls -la
ls -la telemetry_boe_backend/
ls -la telemetry_boe_backend/docker/
cd telemetry_boe_backend/docker/mqttTest && docker-compose up -d
sleep 5 && ps aux | grep -E "(uvicorn|vite|node.*mqtt-proxy|docker.*mosquitto)" | grep -v grep
cd /root && ss -tlnp | grep -E "(1883|9001|8001|5173|8081)"
curl -s --connect-timeout 5 http://18.198.0.86:8081
curl -s --connect-timeout 5 http://18.198.0.86:9001
iptables -L -n | grep -E "(1883|9001|8081|8001|5173)"
iptables -A INPUT -p tcp --dport 8081 -j ACCEPT
curl -s --connect-timeout 5 http://18.198.0.86:8081
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s ifconfig.me
ip addr show | grep -E "inet.*scope global"
curl -s --connect-timeout 5 http://165.227.133.135:8081
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://165.227.133.135:8081" > .env && echo "VITE_API_URL=http://165.227.133.135:8001" >> .env
cat .env
curl -s --connect-timeout 5 http://165.227.133.135:8001
cd /root && ps aux | grep uvicorn
sleep 3 && curl -s --connect-timeout 5 http://165.227.133.135:8001
curl -s http://localhost:8001
cd telemetry_boe_backend && source AmbV/venvAresDesktop/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
pip install uvicorn fastapi
ls -la AmbV/
source AmbV/venvAresDesktop/bin/activate && which python && which pip
ls -la AmbV/venvAresDesktop/bin/
sleep 3 && curl -s http://localhost:8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s http://localhost:8001
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://104.248.102.136:8081" > .env && echo "VITE_API_URL=http://104.248.102.136:8001" >> .env
cat .env
curl -s --connect-timeout 5 http://104.248.102.136:8081
curl -s --connect-timeout 5 http://104.248.102.136:8001
cd /root && ps aux | grep uvicorn
sleep 5 && curl -s --connect-timeout 5 http://104.248.102.136:8001
curl -s http://localhost:8001
cd telemetry_boe_backend && AmbV/venvAresDesktop/bin/uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
ls -la AmbV/venvAresDesktop/bin/uvicorn
sleep 5 && curl -s http://localhost:8001
AmbV/venvAresDesktop/bin/python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
AmbV/venvAresDesktop/bin/pip install uvicorn fastapi
AmbV/venvAresDesktop/bin/pip3 install uvicorn fastapi
ls -la AmbV/venvAresDesktop/bin/ | grep pip
/root/telemetry_boe_backend/AmbV/venvAresDesktop/bin/pip install uvicorn fastapi
pip3 install uvicorn fastapi
apt update && apt install -y python3-uvicorn python3-fastapi
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux | grep -E "(uvicorn|npm|docker-compose|node)" | grep -v grep
netstat -tlnp | grep -E "(8001|5173|1883|9001)"
ss -tlnp | grep -E "(8001|5173|1883|9001)"
curl -s -o /dev/null -w "%{http_code}" http://localhost:8001 && echo " - Backend status" && curl -s -o /dev/null -w "%{http_code}" http://localhost:5173 && echo " - Frontend status"
cd telemetry_boe_frontend && ls -la | grep env
cat .env
echo "VITE_MQTT_URL=ws://localhost:9001" > .env && echo "VITE_API_URL=http://localhost:8001" >> .env && cat .env
cd .. && ps aux | grep -E "(vite|node.*frontend)" | grep -v grep
./stop_services.sh
sleep 5 && ss -tlnp | grep -E "(8001|5173|1883|9001)"
sleep 10 && ss -tlnp | grep -E "(8001|5173|1883|9001)"
curl -s http://localhost:5173 | head -20
curl -s -I http://localhost:9001 || echo "MQTT WebSocket non risponde a HTTP"
ps aux | grep -E "(vite|node.*frontend)" | grep -v grep
cd telemetry_boe_frontend && cat .env
cd .. && curl -s "http://localhost:8001/scan" | head -5
docker ps | grep mosquitto
docker logs mqtttest_mosquitto_1 --tail 10
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host 0.0.0.0 &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host 0.0.0.0 &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host 0.0.0.0 &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host 0.0.0.0 &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
node mqtt-proxy.js &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
echo "=== Riavvio servizi ===" && ./stop_services.sh && sleep 3 && ./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root && node mqtt-proxy.js &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && source AmbV/venvAresDesktop/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
node mqtt-proxy.js &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
chmod +x start_services.sh && ./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && source AmbV/venvAresDesktop/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
AmbV/venvAresDesktop/bin/uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && AmbV/venvAresDesktop/bin/uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
AmbV/venvAresDesktop/bin/python -m uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux | grep -E "(vite|uvicorn|docker)" | grep -v grep
chmod +x test_external_access.sh && ./test_external_access.sh
iptables -L -n | head -20
iptables -A INPUT -p tcp --dport 1883 -j ACCEPT && iptables -A INPUT -p tcp --dport 9001 -j ACCEPT && echo "Regole MQTT aggiunte"
./test_external_access.sh
curl -s http://localhost:5173 | head -3
chmod +x configure_firewall.sh && ./configure_firewall.sh
./test_external_access.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
pkill -f "vite --host" && sleep 2 && cd telemetry_boe_frontend && npm run dev -- --host 0.0.0.0 &
sleep 5 && ps aux | grep vite | grep -v grep
cd telemetry_boe_frontend && npm run dev -- --host 0.0.0.0 &
sleep 3 && echo "=== Stato servizi ===" && ss -tlnp | grep -E "(8001|5173|1883|9001)" && echo "" && echo "=== Processi attivi ===" && ps aux | grep -E "(uvicorn|vite|docker.*mosquitto)" | grep -v grep
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && ls -la | grep env
cd telemetry_boe_frontend && cat .env
cat .env
curl -s ifconfig.me
cd .. && netstat -tlnp | grep -E "(1883|9001)"
ss -tlnp | grep -E "(1883|9001)"
ufw status
telnet 18.198.0.86 9001
telnet localhost 9001
iptables -L -n | grep -E "(1883|9001)"
npm install ws
sleep 2 && ps aux | grep mqtt-proxy
node mqtt-proxy.js
sleep 2 && ps aux | grep mqtt-proxy
ss -tlnp | grep 8081
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://18.198.0.86:8081" > .env && echo "VITE_API_URL=http://18.198.0.86:8001" >> .env
cat .env
cd .. && ./stop_services.sh
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s http://localhost:8081
curl -s http://18.198.0.86:8081
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root && curl -s http://18.198.0.86:8081
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s ifconfig.me
curl -s ipinfo.io/ip
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://18.198.0.86:9001" > .env && echo "VITE_API_URL=http://18.198.0.86:8001" >> .env && cat .env
cd .. && ufw status
./stop_services.sh
sleep 10 && ss -tlnp | grep -E "(8001|5173|1883|9001)"
curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:5173 && echo " - Frontend esterno OK" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001 && echo " - Backend esterno OK"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s -I http://18.198.0.86:5173 | head -1
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s http://18.198.0.86:5173 | head -5
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
sleep 8 && echo "=== Verifica stato servizi ===" && ss -tlnp | grep -E "(8001|5173|1883|9001)"
echo "=== Test connessioni ===" && echo "Backend (8001):" && curl -s -o /dev/null -w "%{http_code}" http://localhost:8001 && echo " - OK" && echo "Frontend (5173):" && curl -s -o /dev/null -w "%{http_code}" http://localhost:5173 && echo " - OK" && echo "MQTT Container:" && docker ps | grep mosquitto | wc -l && echo " - Container attivo"
cd telemetry_boe_frontend && cat .env
cd .. && docker logs mqtttest_mosquitto_1 --tail 5
echo "=== Stato finale servizi ===" && echo "📡 MQTT Server: localhost:1883 (Docker)" && echo "🌐 MQTT WebSocket: localhost:9001 (Docker)" && echo "🔧 Backend API: http://localhost:8001" && echo "📱 Frontend: http://localhost:5173" && echo "" && echo "=== Processi attivi ===" && ps aux | grep -E "(uvicorn|vite|docker.*mosquitto)" | grep -v grep
ss -tlnp | grep 8001
curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001/scan
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ufw status
curl -s http://localhost:8001/scan
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://localhost:9001" > .env && echo "VITE_API_URL=http://localhost:8001" >> .env && cat .env
cd .. && ./stop_services.sh
sleep 10 && echo "=== Test connessioni ===" && echo "Backend locale:" && curl -s -o /dev/null -w "%{http_code}" http://localhost:8001/scan && echo " - OK" && echo "Backend esterno:" && curl -s -o /dev/null -w "%{http_code}" http://18.198.0.86:8001/scan && echo " - OK"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ss -tlnp | grep -E "(8001|5173|1883|9001)"
curl -s http://localhost:5173 | head -5
curl -s http://localhost:8001/scan
netstat -tlnp | grep 8001 || ss -tlnp | grep 8001
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://104.248.102.136:9001" > .env && echo "VITE_API_URL=http://104.248.102.136:8001" >> .env && cat .env
cd .. && curl -s -o /dev/null -w "%{http_code}" http://104.248.102.136:8001/scan
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ss -tlnp | grep 8001
ps aux | grep vite | grep -v grep
cd telemetry_boe_backend && ls -la
cd .. && which nginx || apt update && apt install -y nginx
cat > /etc/nginx/sites-available/backend-proxy << 'EOF'
server {
    listen 80;
    server_name 104.248.102.136;

    location /api/ {
        proxy_pass http://localhost:8001/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location / {
        proxy_pass http://localhost:5173/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
EOF

ln -sf /etc/nginx/sites-available/backend-proxy /etc/nginx/sites-enabled/ && rm -f /etc/nginx/sites-enabled/default && nginx -t && systemctl restart nginx
ls -la /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/telemetry && nginx -t && systemctl restart nginx
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://104.248.102.136:9001" > .env && echo "VITE_API_URL=http://104.248.102.136/api" >> .env && cat .env
cd .. && curl -s http://104.248.102.136/api/scan
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
systemctl status nginx && ss -tlnp | grep :80
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && echo "VITE_MQTT_URL=ws://localhost:9001" > .env && echo "VITE_API_URL=http://localhost:8001" >> .env && cat .env
cd .. && curl -s http://localhost:8001/scan
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux | grep -E "(uvicorn|vite|docker)" | grep -v grep
curl -v http://localhost:8001/scan 2>&1 | head -10
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
chmod +x start_services.sh && ./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s http://localhost:8001 | head -5
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ip route show
chmod +x fix_external_access.sh restore_all.sh
cd /root/vpn && chmod +x fix_external_access.sh restore_all.sh
./fix_external_access.sh
curl -I http://165.227.133.135:5173
curl -I http://165.227.133.135:8001
./disconnect_vpn.sh
curl -I http://165.227.133.135:5173
./connect_vpn.sh
sed -i '/block-outside-dns/d' buoystage.ovpn
./connect_vpn.sh
tail -10 /var/log/openvpn.log
openvpn --config buoystage.ovpn --auth-nocache
./connect_vpn.sh
openvpn --config buoystage.ovpn --daemon --log /var/log/openvpn.log --writepid /var/run/openvpn.pid --auth-nocache
sleep 3 && ps aux | grep openvpn | grep -v grep
ip addr show tun0
tail -20 /var/log/openvpn.log
sleep 5 && ip addr show tun0
ps aux | grep openvpn | grep -v grep
head -10 buoystage.ovpn
openvpn --config buoystage.ovpn --auth-nocache --verb 3
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep
netstat -tlnp | grep -E "(1883|9001|8001|5173)"
ss -tlnp | grep -E "(1883|9001|8001|5173)"
curl -s -o /dev/null -w "%{http_code}" http://localhost:8001 && echo " - Backend API" && curl -s -o /dev/null -w "%{http_code}" http://localhost:5173 && echo " - Frontend"
ls
./start_services.sh 
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s -I http://localhost:8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host
npm run dev -- --host
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
openvpn --config buoystage.ovpn --auth-nocache --verb 3
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux
ps aux | grep -i "npm\|node\|react"
netstat -tlnp | grep LISTEN
ss -tlnp | grep LISTEN
docker ps
ps aux | grep -E "(npm|vite|telemetry)" | grep -v grep
cd telemetry_boe_frontend && ps aux | grep -E "(node|npm|vite)" | grep -v grep
ss -tlnp | grep -E "(3000|5173|8080|4173)"
sleep 3 && ss -tlnp | grep -E "(3000|5173|8080|4173)"
ps aux | grep -E "(vite|npm)" | grep -v grep
npm run dev
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
mkdir -p vpn && cd vpn && pwd
pwd && ls -la
ls -la
ls -la pki/
head -20 buoystage.ovpn
grep -E "(BEGIN|END)" buoystage.ovpn
apt install -y openvpn
sleep 10 && ps aux | grep openvpn | grep -v grep
journalctl -u openvpn --since "5 minutes ago" | tail -20
openvpn --config buoystage.ovpn --auth-nocache
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_frontend && npm run dev -- --host
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/vpn && chmod +x connect_vpn.sh disconnect_vpn.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/vpn && pwd
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/vpn && pwd
chmod +x connect_vpn.sh disconnect_vpn.sh
ls -la *.sh
ls -la
ip route show
chmod +x setup_frontend_access.sh restore_routing.sh
./setup_frontend_access.sh
curl -I http://165.227.133.135:5173
curl -I http://165.227.133.135:8001
ls -la
ps aux | grep -E "(vite|uvicorn)" | grep -v grep
kill 850094 850095 852039
sleep 2 && ps aux | grep -E "(vite|uvicorn)" | grep -v grep
kill -9 852039
ps aux | grep -E "(vite|uvicorn)" | grep -v grep
ss -tlnp | grep -E "(5173|8001)"
sleep 5 && ps aux | grep -E "(vite|uvicorn)" | grep -v grep
ss -tlnp | grep -E "(5173|8001)"
curl -I http://localhost:8001/docs
curl -I http://localhost:5173
./setup_frontend_access.sh
curl -I http://165.227.133.135:5173
curl -I http://165.227.133.135:8001
ip rule show
sudo reboot
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend && source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/telemetry_boe_backend && source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ip route show
ip addr show
ip route show
ps aux | grep -E "(uvicorn|vite|openvpn)" | grep -v grep
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
npm run dev
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
which openvpn
which nmcli
ls /etc/openvpn/
ls /etc/openvpn/client/
systemctl status openvpn
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux | grep openvpn
cd vpn && ./connect_vpn.sh
tail -f /var/log/openvpn.log
ls -la /var/log/ | grep openvpn
ls -la /var/log/openvpn/
sudo openvpn --config buoystage.ovpn --verb 3
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./stop_services.sh
echo "=== STATO VPN ===" && systemctl status openvpn@* 2>/dev/null || echo "Nessun servizio OpenVPN attivo" && echo -e "\n=== ALTRI SERVIZI ATTIVI ===" && systemctl list-units --type=service --state=running | grep -v systemd | head -20 && echo -e "\n=== PROCESSI IN ASCOLTO ===" && ss -tlnp | grep LISTEN | head -10
echo "=== FERMANDO SERVIZI NON ESSENZIALI ===" && echo "Fermando mosquitto di sistema..." && systemctl stop mosquitto && echo "Fermando nginx..." && systemctl stop nginx && echo "Fermando processi node rimasti..." && pkill -f "node" 2>/dev/null || echo "Nessun processo node trovato"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
sleep 10 && echo "=== STATO SERVIZI TELEMETRY BOE ===" && echo -e "\n1. MQTT Server:" && docker ps | grep mosquitto && echo -e "\n2. Backend API:" && curl -s -o /dev/null -w "HTTP %{http_code}" http://localhost:8001 && echo -e "\n3. Frontend:" && curl -s -o /dev/null -w "HTTP %{http_code}" http://localhost:5173 && echo -e "\n4. MQTT Porte:" && ss -tlnp | grep -E "(1883|9001)" && echo -e "\n5. Processi:" && ps aux | grep -E "(uvicorn|npm|vite)" | grep -v grep
./stop_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
pkill -f uvicorn && sleep 2 && cd telemetry_boe_backend && source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s http://localhost:8001/auth/users/list | jq .
echo "=== UTENTI PRESENTI NEL DATABASE ===" && echo "" && echo "1. ADMIN (Utente di default):" && echo "   Username: admin" && echo "   Password: admin123" && echo "   Email: admin@telemetry-boe.com" && echo "   Ruolo: admin" && echo "   Nome: Amministratore Sistema" && echo "" && echo "2. FEDERICO (Utente registrato):" && echo "   Username: Federico" && echo "   Password: [registrata tramite form]" && echo "   Email: ZXerniXZ@gmail.com" && echo "   Ruolo: user" && echo "   Nome: Federico Navoni" && echo "" && echo "=== CREDENZIALI DI ACCESSO ===" && echo "" && echo "Per accedere al sistema:" && echo "1. Vai su http://localhost:5173" && echo "2. Usa le credenziali admin/admin123" && echo "3. Oppure registra un nuovo utente su /register"
echo "=== TEST LOGIN ADMIN ===" && curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"admin","password":"admin123"}' | jq .
ps aux | grep uvicorn | grep -v grep
cd telemetry_boe_backend && python3 -c "from fetch_boe.database import user_db; user = user_db.authenticate_user('admin', 'admin123'); print('User found:', user is not None); print('User data:', user)"
cd /root && curl -X POST http://localhost:8001/auth/register -H "Content-Type: application/json" -d '{"username":"testuser","password":"test123","email":"test@example.com","full_name":"Test User","phone":"123456789"}' | jq .
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"admin","password":"admin123"}' | jq .
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"testuser","password":"test123"}' | jq .
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"admin","password":"admin123"}' | jq .
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"testuser","password":"test123"}' | jq .
curl -s http://localhost:8001/auth/users/list | jq .
curl -X DELETE http://localhost:8001/auth/reset-database | jq .
ls -la telemetry_boe_backend/users.db
rm telemetry_boe_backend/users.db && echo "Database eliminato con successo!"
sleep 5 && curl -s http://localhost:8001/auth/users/list | jq .
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
chmod +x start_services.sh && ./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -s http://localhost:8001/auth/users/list | python3 -m json.tool
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
root@ubuntu-s-2vcpu-4gb-fra1-01:~# cd telemetry_boe_backend && source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
INFO:     Will watch for changes in these directories: ['/root/telemetry_boe_backend']
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host 0.0.0.0
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
pkill -f "uvicorn|npm"
sleep 5 && echo "=== TEST CONFIGURAZIONE VPN ===" && echo "Backend API:" && curl -s http://10.8.0.9:8001/ | head -1 && echo "Frontend:" && curl -s http://10.8.0.9:5173/ | head -1 && echo "MQTT:" && docker ps | grep mosquitto | wc -l && echo "Login test:" && curl -X POST http://10.8.0.9:8001/auth/login -H "Content-Type: application/json" -d '{"username": "admin", "password": "admin123"}' | python3 -c "import sys, json; data=json.load(sys.stdin); print('✅ Login OK - Token:', data['access_token'][:20] + '...')"
echo "=== TEST MQTT VPN ===" && echo "MQTT TCP (1883):" && nc -z 10.8.0.9 1883 && echo "✅ MQTT TCP OK" || echo "❌ MQTT TCP FAILED" && echo "MQTT WebSocket (9001):" && ss -tlnp | grep 9001 | grep 10.8.0.9 && echo "✅ MQTT WebSocket OK" || echo "❌ MQTT WebSocket FAILED"
cd telemetry_boe_backend/docker/mqttTest && docker-compose down
docker-compose up -d
cd /root && echo "=== TEST FINALE VPN ===" && echo "MQTT WebSocket (9001):" && ss -tlnp | grep 9001 && echo "Test connessione WebSocket:" && nc -z 10.8.0.9 9001 && echo "✅ WebSocket MQTT OK" || echo "❌ WebSocket MQTT FAILED"
pkill -f "uvicorn|npm"
ps aux | grep -E "(uvicorn|npm)" | grep -v grep
chmod +x start_services.sh && ./start_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run dev -- --host 0.0.0.0
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_backend && source venv/bin/activate && uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux | grep uvicorn
python3 list_users.py
ps aux | grep -E "(uvicorn|npm|docker)" | grep -v grep
netstat -tlnp | grep -E "(8001|5173|1883|9001)"
ss -tlnp | grep -E "(8001|5173|1883|9001)"
curl -s http://localhost:8001/auth/login -X POST -H "Content-Type: application/json" -d '{"username": "admin", "password": "admin123"}' | python3 -m json.tool
curl -s http://localhost:8001/ | head -20
ps aux | grep uvicorn | grep -v grep
cd telemetry_boe_backend && source venv/bin/activate && python3 -c "import fetch_boe.api_server; print('Import successful')"
pkill -f uvicorn
cd /root && pkill -f uvicorn
sleep 3 && curl -s http://localhost:8001/ | head -10
ps aux | grep uvicorn
kill -9 30414
cd telemetry_boe_backend && source venv/bin/activate && nohup uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload > backend.log 2>&1 &
sleep 2 && tail -20 telemetry_boe_backend/backend.log
ss -tlnp | grep 8001
kill -9 32765
sleep 3 && curl -s http://localhost:8001/ | head -10
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username": "admin", "password": "admin123"}'
curl -s http://localhost:5173/ | head -10
ps aux | grep npm
sleep 5 && curl -s http://localhost:5173/ | head -10
ss -tlnp | grep -E "(8001|5173)"
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username": "admin", "password": "admin123"}' | python3 -m json.tool
docker ps | grep mqtt
docker ps -a | grep mqtt
cd telemetry_boe_backend/docker/mqttTest && docker-compose up -d
docker ps | grep mosquitto
ss -tlnp | grep -E "(1883|9001)"
curl -I http://localhost:9001
cd /root
echo "=== STATO SERVIZI ===" && echo "Backend (8001):" && curl -s http://localhost:8001/ | head -1 && echo "Frontend (5173):" && curl -s http://localhost:5173/ | head -1 && echo "MQTT (1883):" && docker ps | grep mosquitto | wc -l && echo "WebSocket MQTT (9001):" && ss -tlnp | grep 9001 | wc -l
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username": "admin", "password": "admin123"}' | python3 -c "import sys, json; data=json.load(sys.stdin); print('✅ Login OK - Token:', data['access_token'][:20] + '...')"
ls
./start_services.sh 
ifconfig
apt install net-tools
ifconfig
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
chmod +x test_services.sh
./test_services.sh
sleep 10 && ./test_services.sh
curl -s http://localhost:8001/docs | head -5
curl -s http://localhost:5173 | head -5
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
./stop_hybrid_services.sh
sudo mkdir -p /etc/docker
chmod +x build_for_vpn.sh
./build_for_vpn.sh
docker build --network=host -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose up -d
sleep 10 && ./test_services.sh
docker-compose ps
docker-compose logs frontend
docker build --network=host -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose down && docker-compose up -d
sleep 15 && ./test_services.sh
docker-compose ps
docker-compose logs frontend --tail=20
docker-compose logs --tail=20 frontend
docker-compose down && docker rmi telemetry_frontend:latest
docker build --network=host -t telemetry_frontend:latest telemetry_boe_frontend/ && docker-compose up -d
sleep 20 && docker-compose logs --tail=10 frontend
./test_services.sh
pkill -f "uvicorn.*api_server" 2>/dev/null || true
sleep 5 && ./test_services.sh
curl -s http://localhost:5173 | head -3 && echo && curl -s http://localhost:8001/docs | head -3
docker-compose ps
docker-compose logs --tail=10 backend
sleep 5 && docker-compose logs --tail=5 backend
curl -H "Origin: http://10.8.0.9:5173" -H "Access-Control-Request-Method: GET" -H "Access-Control-Request-Headers: Content-Type" -X OPTIONS http://10.8.0.9:8001/scan
rm -f .wget-hsts .lesshst .cloud-locale-test.skip
rm -rf node_modules package.json package-lock.json
pkill -f "uvicorn\|npm.*dev\|vite" 2>/dev/null || true
docker-compose down
docker ps -a
docker container prune -f
docker-compose up -d
docker-compose ps
docker-compose logs --tail=5
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ls -la /usr/bin/python*
ls -la /usr/local/bin/python*
readlink -f /proc/89317/exe
ls -la /usr/local/bin/python3.11
python3.13 -c "import nmap; print('nmap available in python3.13')"
which uvicorn
find /usr -name "uvicorn" 2>/dev/null
ls -la /usr/local/bin/
find /usr/local -name "uvicorn" 2>/dev/null
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker logs telemetry_backend --tail 50
cd /root && docker-compose stop backend
docker build -t telemetry_backend:latest ./telemetry_boe_backend
./build_for_vpn.sh
docker-compose up -d
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
which python3.11
/usr/bin/python3.11 -c "import nmap; print('nmap available in /usr/bin/python3.11')"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
curl -v -H "Origin: http://10.8.0.9:5173" http://10.8.0.9:8001/scan
which nmap
cd telemetry_boe_backend && python -c "import nmap; print('nmap module is available')"
python3 -c "import nmap; print('nmap module is available')"
cd venv && source bin/activate && python -c "import nmap; print('nmap module is available')"
cd .. && source venv/bin/activate && python -c "
import nmap
import os
SCAN_SUBNET = os.environ.get('SCAN_SUBNET', '10.8.0.0/24')
MIN_LAST_OCTET = int(os.environ.get('MIN_LAST_OCTET', '30'))
print(f'SCAN_SUBNET: {SCAN_SUBNET}')
print(f'MIN_LAST_OCTET: {MIN_LAST_OCTET}')

nm = nmap.PortScanner()
result = nm.scan(hosts=SCAN_SUBNET, arguments='-sn -n -T4')
print(f'Scan result: {result}')

found = []
for host in nm.all_hosts():
    try:
        last_octet = int(host.strip().split('.')[-1])
        if last_octet > MIN_LAST_OCTET:
            found.append(host)
    except Exception as e:
        print(f'Error processing {host}: {e}')
        continue

print(f'Found hosts: {found}')
"
ps aux | grep uvicorn
cat /proc/86557/environ | tr '\0' '\n' | grep -E "(PATH|VIRTUAL_ENV|PYTHONPATH)"
ls -la /usr/local/bin/python3.11
kill 86557
sleep 2 && ps aux | grep uvicorn
kill 88074
sleep 3 && ps aux | grep uvicorn | grep -v grep
pkill -f uvicorn
pkill -f "fetch_boe"
sleep 2 && ps aux | grep -E "(uvicorn|fetch_boe)" | grep -v grep
ps aux | grep start_hybrid
cd .. && ps aux | grep bash
pip3 install python-nmap
deactivate && pip3 install python-nmap
apt search python3-nmap
pip3 install python-nmap --break-system-packages
python3 -c "import nmap; print('nmap module is available system-wide')"
curl -v -H "Origin: http://10.8.0.9:5173" http://10.8.0.9:8001/scan
ps aux | grep uvicorn | grep -v grep
pkill -f uvicorn && sleep 5
ps aux | grep uvicorn | grep -v grep
curl -v -H "Origin: http://10.8.0.9:5173" http://10.8.0.9:8001/scan
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
./start_hybrid_services.sh &
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
mkdir -p mqtt/config mqtt/data mqtt/log
cp telemetry_boe_backend/docker/mqttTest/mosquitto/config/mosquitto.conf mqtt/config/
chmod +x start_docker_services.sh stop_docker_services.sh
docker-compose config
docker-compose down
docker-compose build backend
cat /etc/resolv.conf
docker-compose build backend
chmod +x start_hybrid_services.sh
docker-compose -f docker-compose.hybrid.yml up -d
sudo netstat -tulpn | grep 1883
docker ps
docker stop mqtttest_mosquitto_1
docker-compose -f docker-compose.hybrid.yml up -d
docker ps
chmod +x stop_hybrid_services.sh
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ps aux | grep -E "(uvicorn|npm|docker-compose)" | grep -v grep
netstat -tlnp | grep -E "(8001|5173|5174|1883|9001)"
docker ps | grep mqtt
curl -s -o /dev/null -w "%{http_code}" http://localhost:8001 || echo "Backend non raggiungibile"
curl -s -o /dev/null -w "%{http_code}" http://localhost:5173 || echo "Frontend porta 5173 non raggiungibile"
mkdir -p mqtt/config mqtt/data mqtt/log
chmod +x docker-services.sh
./docker-services.sh build
docker-compose up -d --build
docker ps
ssudo docker compose down
docker compose down
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker ps -a
cd telemetry_boe_frontend && npm run build
npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
docker ps --filter "name=telemetry_frontend"
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
docker ps --filter "name=telemetry_frontend"
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
docker ps --filter "name=telemetry_frontend"
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/ && docker-compose restart frontend
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
docker ps --filter "name=telemetry_frontend"
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
docker ps --filter "name=telemetry_frontend"
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
pwd && ls
npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run build
cd .. && docker build -t telemetry_frontend:latest telemetry_boe_frontend/
docker-compose restart frontend
cd telemetry_boe_frontend && docker build -t telemetry_frontend:latest .
cd .. && docker-compose restart frontend
cd telemetry_boe_frontend && docker build -t telemetry_frontend:latest . && cd .. && docker-compose restart frontend
docker-compose ps
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run build
docker build -t telemetry_frontend:latest . && cd .. && docker-compose restart frontend
cd telemetry_boe_frontend && docker build -t telemetry_frontend:latest . && cd .. && docker-compose restart frontend
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run build
cd /root && docker ps
cd /root && docker-compose down
cd /root && docker-compose build frontend
cd /root/telemetry_boe_frontend && docker build -t telemetry_frontend:latest .
cd /root && docker-compose up -d
docker ps
docker logs telemetry_frontend
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker logs telemetry_frontend --tail 50
cd /root && docker-compose stop frontend
cd /root/telemetry_boe_frontend && docker build -t telemetry_frontend:latest .
cd /root && docker-compose up -d frontend
cd /root && docker-compose rm -f frontend
cd /root && docker-compose up -d frontend
cd /root && docker-compose stop frontend && cd /root/telemetry_boe_frontend && docker build -t telemetry_frontend:latest . && cd /root && docker-compose up -d frontend
cd /root && docker-compose rm -f frontend && docker-compose up -d frontend
cd /root && docker-compose stop frontend && docker-compose rm -f frontend
cd /root/telemetry_boe_frontend && docker build -t telemetry_frontend:latest . && cd /root && docker-compose up -d frontend
docker ps
cd /root && docker-compose stop frontend && docker-compose rm -f frontend && cd /root/telemetry_boe_frontend && docker build -t telemetry_frontend:latest . && cd /root && docker-compose up -d frontend
docker logs telemetry_frontend --tail 20
cd /root && docker-compose stop frontend && docker-compose rm -f frontend && cd /root/telemetry_boe_frontend && docker build -t telemetry_frontend:latest . && cd /root && docker-compose up -d frontend
ls
./stop_docker_services.sh 
./start_docker_services.sh 
ls
openvpn 
clear
ls
cat vpn/
ls vpn/
ls
docker ps
docekr sp
docker ps
docker compose down
docker-compose down
./start_docker_services.sh 
if config
ifconfig
ps aux | grep openvpn
. "\root\.cursor-server\bin\af58d92614edb1f72bdd756615d131bf8dfa5290\out\vs\workbench\contrib\terminal\common\scripts\shellIntegration-bash.sh"
ls
docker compose up -d
docker-compose up -d
sdsds
docker ps
ls
./stop_docker_services.sh 
ls
cat users.db 
ls
cd vpn/
ls
cat README.md 
ls
./connect_vpn.sh 
tail -f /var/log/openvpn/
tail -f /var/log/openvpn.log
. "\root\.cursor-server\bin\af58d92614edb1f72bdd756615d131bf8dfa5290\out\vs\workbench\contrib\terminal\common\scripts\shellIntegration-bash.sh"
. "\root\.cursor-server\bin\af58d92614edb1f72bdd756615d131bf8dfa5290\out\vs\workbench\contrib\terminal\common\scripts\shellIntegration-bash.sh"
. "\root\.cursor-server\bin\af58d92614edb1f72bdd756615d131bf8dfa5290\out\vs\workbench\contrib\terminal\common\scripts\shellIntegration-bash.sh"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
ip addr show | grep -E "inet.*global" | awk '{print $2}' | cut -d'/' -f1
docker-compose ps
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root/vpn && sudo openvpn --config buoystage.ovpn --verb 3 --auth-nocache
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
find telemetry_boe_backend -name "*.py" -type f | head -20
sqlite3 users.db ".tables"
apt update && apt install -y sqlite3
sqlite3 users.db ".tables"
sqlite3 users.db "SELECT id, username, email, role, created_at, last_login, is_active, full_name FROM users;"
sqlite3 users.db "SELECT * FROM login_logs ORDER BY timestamp DESC LIMIT 10;"
sqlite3 users.db ".schema users"
sqlite3 users.db "DELETE FROM users WHERE email != 'navonifederico777@gmail.com';"
sqlite3 users.db "SELECT * FROM users;"
rm -f users.db
cd telemetry_boe_backend && python3 -c "from fetch_boe.database import user_db; print('Database inizializzato')"
cd .. && sqlite3 users.db "SELECT id, username, email, role, full_name FROM users;"
cd telemetry_boe_backend && python3 -c "from fetch_boe.database import UserDatabase; db = UserDatabase(); print('Database creato con admin')"
cd .. && sqlite3 users.db "SELECT id, username, email, role, full_name FROM users;"
ls -la telemetry_boe_backend/users.db
sqlite3 telemetry_boe_backend/users.db "SELECT id, username, email, role, full_name FROM users;"
sqlite3 telemetry_boe_backend/users.db "DELETE FROM users WHERE email != 'navonifederico777@gmail.com';"
sqlite3 telemetry_boe_backend/users.db "SELECT id, username, email, role, full_name FROM users;"
mkdir -p telemetry_boe_frontend/src/features/admin
./stop_docker_services.sh
./start_docker_services.sh
sqlite3 telemetry_boe_backend/users.db "SELECT id, username, email, role, full_name FROM users;"
curl -X GET http://localhost:8001/auth/users
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"federico","password":"admin123"}'
docker-compose down
docker-compose up -d
sleep 10 && docker-compose ps
docker-compose logs telemetry_frontend --tail=20
docker-compose logs --tail=20
docker-compose restart telemetry_frontend
docker-compose restart
sleep 5 && curl -s http://localhost:5173 | head -10
curl -X GET http://localhost:8001/auth/users
docker-compose restart
curl -X GET http://10.8.0.9:8001/auth/users
sleep 5 && docker-compose ps
sqlite3 telemetry_boe_backend/users.db "SELECT id, username, email, role, full_name FROM users;"
sqlite3 telemetry_boe_backend/users.db "DELETE FROM users WHERE username = 'ZXerniXZ';"
curl -X POST http://localhost:8001/auth/register -H "Content-Type: application/json" -d '{"username":"testuser","password":"test123","email":"test@example.com","full_name":"Test User","role":"user"}'
sqlite3 telemetry_boe_backend/users.db "SELECT id, username, email, role, full_name FROM users;"
docker-compose restart
docker-compose logs --tail=30
docker-compose restart
sleep 5 && docker-compose ps
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker-compose restart
curl -X POST http://localhost:8001/auth/register -H "Content-Type: application/json" -d '{"username":"testuser","password":"test123","email":"test@example.com","full_name":"Test User","role":"user"}'
curl -X POST http://localhost:8001/auth/register -H "Content-Type: application/json" -d '{"username":"normaluser","password":"test123","email":"normal@example.com","full_name":"Normal User","role":"user"}'
curl -X GET http://localhost:8001/auth/users
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
sqlite3 users.db "DELETE FROM users WHERE email != 'navonifederico777@gmail.com';"
sqlite3 users.db "SELECT * FROM users;"
mkdir -p telemetry_boe_frontend/src/features/admin
./stop_docker_services.sh
./start_docker_services.sh
sqlite3 users.db "SELECT id, username, email, role, full_name, is_active FROM users;"
curl -X DELETE http://localhost:8001/auth/reset-database
sqlite3 users.db "SELECT id, username, email, role, full_name, is_active FROM users;"
docker exec telemetry_backend curl -X DELETE http://localhost:8001/auth/reset-database
docker restart telemetry_backend
sleep 5 && docker exec telemetry_backend curl -X DELETE http://localhost:8001/auth/reset-database
docker exec telemetry_backend cat /app/fetch_boe/database.py | grep -A 10 "create_default_admin"
docker-compose down
rm -f users.db telemetry_boe_backend/users.db
./start_docker_services.sh
docker exec telemetry_backend sqlite3 /app/users.db "SELECT id, username, email, role, full_name, is_active FROM users;"
docker exec telemetry_backend curl -s http://localhost:8001/auth/users/list | python3 -m json.tool
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"federico","password":"admin123"}' | python3 -m json.tool
curl -X POST http://localhost:8001/auth/register -H "Content-Type: application/json" -d '{"username":"testuser","password":"test123","email":"test@example.com","full_name":"Test User","phone":"123456789"}' | python3 -m json.tool
docker exec telemetry_backend curl -s http://localhost:8001/auth/users/list | python3 -m json.tool
curl -X DELETE http://localhost:8001/auth/users/2 | python3 -m json.tool
docker exec telemetry_backend curl -s http://localhost:8001/auth/users/list | python3 -m json.tool
docker restart telemetry_frontend
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"federico","password":"admin123"}' | python3 -m json.tool
docker restart telemetry_frontend
docker ps
docker logs telemetry_frontend --tail 20
curl -X POST http://localhost:8001/auth/register -H "Content-Type: application/json" -d '{"username":"viewer","password":"viewer123","email":"viewer@example.com","full_name":"Test Viewer","role":"visualizzatore"}' | python3 -m json.tool
curl -X POST http://localhost:8001/auth/register -H "Content-Type: application/json" -d '{"username":"visualizzatore","password":"viewer123","email":"visualizzatore@example.com","full_name":"Test Visualizzatore","role":"visualizzatore"}' | python3 -m json.tool
curl -X PUT http://localhost:8001/auth/users/5 -H "Content-Type: application/json" -d '{"role":"visualizzatore"}' | python3 -m json.tool
docker exec telemetry_backend curl -s http://localhost:8001/auth/users/list | python3 -m json.tool
docker restart telemetry_frontend
curl -X POST http://localhost:8001/auth/register -H "Content-Type: application/json" -d '{"username":"testviewer","password":"test123","email":"testviewer@example.com","full_name":"Test Viewer User","role":"visualizzatore"}' | python3 -m json.tool
curl -X PUT http://localhost:8001/auth/users/6 -H "Content-Type: application/json" -d '{"role":"visualizzatore"}' | python3 -m json.tool
docker exec telemetry_backend curl -s http://localhost:8001/auth/users/list | python3 -m json.tool
curl -X PUT http://localhost:8001/auth/users/4 -H "Content-Type: application/json" -d '{"role":"visualizzatore"}' | python3 -m json.tool
docker restart telemetry_frontend
docker exec telemetry_backend curl -s http://localhost:8001/auth/users/list | python3 -m json.tool | grep -A 5 -B 5 "federico"
curl -X POST http://localhost:8001/auth/login -H "Content-Type: application/json" -d '{"username":"federico","password":"admin123"}' | python3 -m json.tool
docker logs telemetry_frontend --tail 10
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run build
cd .. && docker-compose build frontend
docker-compose up -d frontend
docker-compose build frontend
docker-compose up -d frontend
docker-compose build frontend
docker-compose up -d frontend
docker-compose build frontend
docker-compose up -d frontend
docker-compose build frontend
docker-compose up -d frontend
docker-compose build frontend
docker-compose up -d frontend
./start_docker_services.sh 
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker-compose build frontend
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker restart telemetry_frontend
docker logs telemetry_frontend --tail=5
node test_assignment_lines.js
docker restart telemetry_frontend
docker logs telemetry_frontend --tail=5
node test_bearing_lines.js
docker restart telemetry_frontend
docker logs telemetry_frontend --tail=5
node test_regatta_bearing.js
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root && ./start_docker_services.sh
docker-compose logs telemetry_frontend --tail=20
docker-compose ps
docker logs telemetry_frontend --tail=10
docker-compose restart telemetry_frontend
docker-compose ps
docker restart telemetry_frontend
docker logs telemetry_frontend --tail=10
node verify_milan_center.js
docker restart telemetry_frontend
docker logs telemetry_frontend --tail=5
node test_draggable_boas.js
ifconfig
docker ps
sudo docker compose up
docker compose up
docker-compose up
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
sudo openvpn --config buoystage.ovpn --verb 3
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd /root && chmod +x vpn/connect_vpn.sh && ./vpn/connect_vpn.sh
cd /root/vpn && chmod +x connect_vpn.sh && ./connect_vpn.sh
tail -20 /var/log/openvpn.log
which openvpn && openvpn --version
cd /root && sleep 5 && ip addr show tun0 2>/dev/null || echo "VPN interface not ready yet"
ps aux | grep openvpn
cd /root && chmod +x start_docker_services.sh && ./start_docker_services.sh
cd /root && sleep 10 && ip addr show tun0 2>/dev/null || echo "Checking VPN status..." && ps aux | grep openvpn | grep -v grep
docker ps -ax
docker ps -a
docker ps 
docker eclipse-mosquito:2.0 start
docker start eclipse-mosquito:2.0
docker start66c
docker start 66c
docker start b7c04ca7b66c
docker stop 
ls
./stop_docker_services.sh 
./start_docker_services.sh 
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker ps -a
docker ps
docker images
chmod +x start_docker_services.sh && ./start_docker_services.sh
netstat -tlnp | grep :1883
systemctl status mosquitto
systemctl stop mosquitto
ip route
ip addr show
ps aux | grep -E "(wg|openvpn|vpn)" | grep -v grep
ls -la /etc/wireguard/ 2>/dev/null || ls -la /etc/openvpn/ 2>/dev/null || echo "No VPN config found"
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
git checkout -b feat/public-frontend-vpn-split
git init && git add . && git commit -m "Initial commit" && git checkout -b feat/public-frontend-vpn-split
git config --global user.email "dev@telemetry-boe.com" && git config --global user.name "Telemetry BOE Dev" && git add . && git commit -m "Initial commit" && git checkout -b feat/public-frontend-vpn-split
ip route
ip addr show
ps aux | grep -E "(openvpn|wireguard|vpn)" | grep -v grep
mkdir -p deploy/nginx deploy/certs deploy/scripts
mkdir -p deploy/nginx/logs
chmod +x deploy/scripts/setup-ssl.sh
chmod +x deploy/test.sh
chmod +x deploy/scripts/setup-firewall.sh
git add .
git commit -m "feat: implement public frontend access with VPN split tunneling

- Add Nginx reverse proxy with HTTPS support
- Implement split tunneling VPN configuration
- Add firewall setup with UFW
- Create SSL certificate management with Let's Encrypt
- Add comprehensive testing and monitoring scripts
- Update docker-compose for secure architecture
- Add detailed deployment documentation

Architecture:
- Frontend: Public HTTPS access via Nginx
- Backend: Internal access only, VPN connectivity to remote devices
- MQTT: Internal communication
- Security: Firewall, rate limiting, SSL certificates"
git add ROLLBACK_README.md && git commit -m "docs: add rollback procedures and emergency guide"
git log --oneline -5
docker --version && docker-compose --version
ufw --version
cp docker-compose.yml docker-compose.yml.backup
echo "y" | ./deploy/scripts/setup-firewall.sh
ufw --force enable
ufw status verbose
docker-compose down
docker-compose up -d --build
netstat -tlnp | grep :80
systemctl stop nginx && systemctl disable nginx
docker-compose up -d
docker-compose ps
sleep 10 && docker-compose ps
docker-compose logs reverse-proxy
docker-compose restart reverse-proxy
sleep 5 && docker-compose ps
docker-compose logs --tail=10 reverse-proxy
hostname -f
curl -s ifconfig.me
nslookup vrbuoycs.sophyai.io
dig +short vrbuoycs.sophyai.io
ip addr show eth0 | grep inet
curl -s ifconfig.me
nslookup vrbuoycs.sophyai.io
dig +short vrbuoycs.sophyai.io @8.8.8.8
./deploy/scripts/setup-ssl.sh vrbuoycs.sophyai.io admin@vrbuoycs.sophyai.io
ls -la deploy/certs/live/vrbuoycs.sophyai.io/
docker-compose restart reverse-proxy
sleep 5 && docker-compose ps
curl -I http://vrbuoycs.sophyai.io
curl -I https://vrbuoycs.sophyai.io
docker-compose logs frontend
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
nslookup vrbuoycs.sophyai.io
docker-compose stop reverse-proxy
./deploy/scripts/setup-ssl.sh vrbuoycs.sophyai.io admin@vrbuoycs.sophyai.io
ls -la deploy/certs/live/vrbuoycs.sophyai.io/
chmod +x start_docker_services.sh stop_docker_services.sh
./start_docker_services.sh
docker-compose ps
curl -I http://vrbuoycs.sophyai.io
curl -I https://vrbuoycs.sophyai.io
docker-compose logs frontend
docker-compose restart frontend
sleep 30 && docker-compose logs --tail=20 frontend
cp deploy/nginx/index.html deploy/certs/ && docker-compose restart reverse-proxy
curl -I https://vrbuoycs.sophyai.io
docker-compose restart reverse-proxy
curl -I https://vrbuoycs.sophyai.io
docker-compose logs reverse-proxy
docker exec telemetry_frontend sh -c "echo '<html><body><h1>Telemetry BOE - Frontend in costruzione</h1><p>Il frontend React è in fase di build...</p></body></html>' > /app/dist/index.html"
curl -I https://vrbuoycs.sophyai.io
curl -I https://vrbuoycs.sophyai.io/api/health
curl -I http://localhost:8001/health
curl -I https://vrbuoycs.sophyai.io/api/
docker-compose logs backend
curl -I https://vrbuoycs.sophyai.io/api/docs
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run build
npm run build
cd /root && ./start_docker_services.sh
docker-compose ps
curl -I https://vrbuoycs.sophyai.io
curl -I https://vrbuoycs.sophyai.io/api/docs
docker-compose logs frontend | tail -20
curl -s https://vrbuoycs.sophyai.io | head -10
cd telemetry_boe_frontend && npm run build
cd /root && docker-compose restart frontend
curl -I https://vrbuoycs.sophyai.io/mqtt
curl -s https://vrbuoycs.sophyai.io | grep -o 'index-[^"]*\.js'
docker-compose down && docker-compose up -d
sleep 30 && curl -s https://vrbuoycs.sophyai.io | grep -o 'index-[^"]*\.js'
docker-compose logs frontend | tail -10
docker-compose down && docker-compose build --no-cache frontend && docker-compose up -d
docker-compose down && docker rmi telemetry_frontend:latest && docker-compose build frontend && docker-compose up -d
docker-compose build frontend
docker-compose down && docker volume rm root_frontend_build && docker-compose build frontend && docker-compose up -d
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
cd telemetry_boe_frontend && npm run build
cd /root && docker-compose restart reverse-proxy frontend
docker-compose restart telemetry_reverse_proxy telemetry_frontend
docker-compose ps
./start_docker_services.sh
docker-compose ps
curl -I https://vrbuoycs.sophyai.io/mqtt
docker-compose logs telemetry_reverse_proxy | tail -10
docker logs telemetry_reverse_proxy | tail -10
docker network ls
docker inspect telemetry_mqtt | grep -A 10 "Networks"
docker inspect telemetry_reverse_proxy | grep -A 10 "Networks"
docker exec telemetry_reverse_proxy wget -qO- http://mqtt:9001 || echo "Connection failed"
cd telemetry_boe_frontend && npm run build
cd /root && docker-compose restart telemetry_frontend
docker restart telemetry_frontend
curl -s https://vrbuoycs.sophyai.io | head -5
docker logs telemetry_frontend | tail -10
docker restart telemetry_frontend
sleep 30 && curl -s https://vrbuoycs.sophyai.io | head -5
docker logs telemetry_frontend | tail -20
./stop_docker_services.sh && ./start_docker_services.sh
sleep 60 && curl -s https://vrbuoycs.sophyai.io | head -10
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker-compose ps
curl -X GET "https://vrbuoycs.sophyai.io/scan" -H "Accept: application/json"
curl -X GET "http://localhost:8001/scan" -H "Accept: application/json"
docker exec telemetry_backend curl -X GET "http://localhost:8001/scan" -H "Accept: application/json"
docker logs telemetry_backend --tail 20
docker logs telemetry_vpn_client --tail 10
docker restart telemetry_vpn_client
sleep 10 && docker logs telemetry_vpn_client --tail 20
docker exec telemetry_backend python3 -c "import nmap; nm = nmap.PortScanner(); nm.scan(hosts='10.8.0.0/24', arguments='-sn -n -T4'); print('Hosts trovati:', nm.all_hosts())"
docker exec telemetry_vpn_client ip addr show
docker ps -a | grep vpn
ping -c 3 10.8.0.54
docker logs telemetry_vpn_client 2>&1 | head -50
docker-compose up -d vpn-client
docker-compose rm -f vpn-client
docker-compose up -d vpn-client
sleep 10 && docker logs telemetry_vpn_client --tail 20
docker-compose restart backend
curl -X GET "https://vrbuoycs.sophyai.io/scan" -H "Accept: application/json"
docker exec telemetry_backend curl -X GET "http://localhost:8001/scan" -H "Accept: application/json"
docker logs telemetry_backend --tail 10
docker-compose restart backend
docker exec telemetry_backend curl -X GET "http://localhost:8001/scan" -H "Accept: application/json"
docker logs telemetry_backend --tail 5
docker logs telemetry_vpn_client --tail 30
docker-compose stop vpn-client
docker-compose up -d vpn-client
docker-compose rm -f vpn-client
docker-compose up -d vpn-client
ping -c 3 10.8.0.54
docker-compose restart backend
docker exec telemetry_backend curl -X GET "http://localhost:8001/scan-test" -H "Accept: application/json"
curl -X GET "https://vrbuoycs.sophyai.io/scan-test" -H "Accept: application/json"
docker-compose restart reverse-proxy
curl -X GET "https://vrbuoycs.sophyai.io/scan-test" -H "Accept: application/json"
docker-compose restart reverse-proxy
curl -X GET "https://vrbuoycs.sophyai.io/scan-test" -H "Accept: application/json"
docker logs telemetry_reverse_proxy --tail 10
curl -X GET "https://vrbuoycs.sophyai.io/api/health" -H "Accept: application/json"
curl -X GET "https://vrbuoycs.sophyai.io/scan" -H "Accept: application/json"
docker ps | grep nginx
docker exec telemetry_reverse_proxy nginx -t
docker exec telemetry_frontend ls -la /app/dist/
docker exec telemetry_frontend cat /app/dist/index.html
curl -X GET "https://vrbuoycs.sophyai.io/api/scan" -H "Accept: application/json"
docker ps | grep backend
docker logs telemetry_backend --tail 5
curl -X GET "https://vrbuoycs.sophyai.io/scan-test" -H "Accept: application/json" --max-time 10
. "/root/.cursor-server/bin/7111807980fa9c93aedd455ffa44b682c0dc1350/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-bash.sh"
docker-compose ps
curl -k https://vrbuoycs.sophyai.io/health
curl -k https://vrbuoycs.sophyai.io/api/docs
curl -k https://vrbuoycs.sophyai.io/scan-test
docker-compose logs reverse-proxy | tail -20
