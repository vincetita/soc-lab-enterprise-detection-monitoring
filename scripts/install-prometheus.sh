#!/bin/bash
##############################################################################
# SOC LAB - PROMETHEUS INSTALLATION SCRIPT
# File: install-prometheus.sh
#
# Purpose:
# Automated installation of Prometheus, Node Exporter, and Alertmanager
# for the SOC lab on Ubuntu.
#
# Run as:
# sudo bash install-prometheus.sh
#
# Notes:
# - Adjust versions if needed
# - Place your real prometheus.yml, alert.rules.yml, and alertmanager.yml
#   in the paths referenced below
##############################################################################

set -e

PROM_VERSION="2.54.1"
NODE_EXPORTER_VERSION="1.8.2"
ALERTMANAGER_VERSION="0.27.0"

echo "=================================="
echo "Starting Prometheus Installation..."
echo "=================================="

##############################################################################
# 1. UPDATE SYSTEM
##############################################################################

echo "[1/10] Updating system..."
apt update && apt upgrade -y

##############################################################################
# 2. CREATE USERS
##############################################################################

echo "[2/10] Creating service users..."
useradd --no-create-home --shell /usr/sbin/nologin prometheus || true
useradd --no-create-home --shell /usr/sbin/nologin node_exporter || true
useradd --no-create-home --shell /usr/sbin/nologin alertmanager || true

##############################################################################
# 3. CREATE DIRECTORIES
##############################################################################

echo "[3/10] Creating directories..."
mkdir -p /etc/prometheus
mkdir -p /var/lib/prometheus
mkdir -p /etc/alertmanager
mkdir -p /var/lib/alertmanager

chown -R prometheus:prometheus /etc/prometheus /var/lib/prometheus
chown -R alertmanager:alertmanager /etc/alertmanager /var/lib/alertmanager

##############################################################################
# 4. DOWNLOAD PROMETHEUS
##############################################################################

echo "[4/10] Downloading Prometheus..."
cd /tmp
wget https://github.com/prometheus/prometheus/releases/download/v${PROM_VERSION}/prometheus-${PROM_VERSION}.linux-amd64.tar.gz
tar -xzf prometheus-${PROM_VERSION}.linux-amd64.tar.gz

##############################################################################
# 5. INSTALL PROMETHEUS
##############################################################################

echo "[5/10] Installing Prometheus binaries..."
cp /tmp/prometheus-${PROM_VERSION}.linux-amd64/prometheus /usr/local/bin/
cp /tmp/prometheus-${PROM_VERSION}.linux-amd64/promtool /usr/local/bin/

cp -r /tmp/prometheus-${PROM_VERSION}.linux-amd64/consoles /etc/prometheus
cp -r /tmp/prometheus-${PROM_VERSION}.linux-amd64/console_libraries /etc/prometheus

chown prometheus:prometheus /usr/local/bin/prometheus /usr/local/bin/promtool
chown -R prometheus:prometheus /etc/prometheus /var/lib/prometheus

##############################################################################
# 6. DOWNLOAD AND INSTALL NODE EXPORTER
##############################################################################

echo "[6/10] Installing Node Exporter..."
cd /tmp
wget https://github.com/prometheus/node_exporter/releases/download/v${NODE_EXPORTER_VERSION}/node_exporter-${NODE_EXPORTER_VERSION}.linux-amd64.tar.gz
tar -xzf node_exporter-${NODE_EXPORTER_VERSION}.linux-amd64.tar.gz

cp /tmp/node_exporter-${NODE_EXPORTER_VERSION}.linux-amd64/node_exporter /usr/local/bin/
chown node_exporter:node_exporter /usr/local/bin/node_exporter

##############################################################################
# 7. DOWNLOAD AND INSTALL ALERTMANAGER
##############################################################################

echo "[7/10] Installing Alertmanager..."
cd /tmp
wget https://github.com/prometheus/alertmanager/releases/download/v${ALERTMANAGER_VERSION}/alertmanager-${ALERTMANAGER_VERSION}.linux-amd64.tar.gz
tar -xzf alertmanager-${ALERTMANAGER_VERSION}.linux-amd64.tar.gz

cp /tmp/alertmanager-${ALERTMANAGER_VERSION}.linux-amd64/alertmanager /usr/local/bin/
cp /tmp/alertmanager-${ALERTMANAGER_VERSION}.linux-amd64/amtool /usr/local/bin/

chown alertmanager:alertmanager /usr/local/bin/alertmanager /usr/local/bin/amtool

##############################################################################
# 8. INSTALL CONFIG FILES
##############################################################################

echo "[8/10] Creating placeholder config files..."

cat > /etc/prometheus/prometheus.yml <<'EOF'
global:
  scrape_interval: 15s
  evaluation_interval: 15s

alerting:
  alertmanagers:
    - static_configs:
        - targets:
            - "192.168.117.127:9093"

rule_files:
  - "/etc/prometheus/alert.rules.yml"

scrape_configs:
  - job_name: "prometheus"
    static_configs:
      - targets: ["192.168.117.127:9090"]

  - job_name: "ubuntu-node"
    static_configs:
      - targets: ["192.168.117.129:9100"]
EOF

cat > /etc/prometheus/alert.rules.yml <<'EOF'
groups:
  - name: soc-lab-alerts
    rules:
      - alert: InstanceDown
        expr: up == 0
        for: 30s
        labels:
          severity: critical
        annotations:
          summary: "Instance down ({{ $labels.instance }})"
          description: "Prometheus target is not reachable."
EOF

cat > /etc/alertmanager/alertmanager.yml <<'EOF'
global:
  resolve_timeout: 5m

route:
  receiver: "default-receiver"

receivers:
  - name: "default-receiver"
    webhook_configs:
      - url: "http://localhost:5001/alert"
        send_resolved: true
EOF

chown prometheus:prometheus /etc/prometheus/prometheus.yml /etc/prometheus/alert.rules.yml
chown alertmanager:alertmanager /etc/alertmanager/alertmanager.yml

##############################################################################
# 9. CREATE SYSTEMD SERVICES
##############################################################################

echo "[9/10] Creating systemd service files..."

cat > /etc/systemd/system/prometheus.service <<'EOF'
[Unit]
Description=Prometheus Monitoring
Wants=network-online.target
After=network-online.target

[Service]
User=prometheus
Group=prometheus
Type=simple
ExecStart=/usr/local/bin/prometheus \
  --config.file=/etc/prometheus/prometheus.yml \
  --storage.tsdb.path=/var/lib/prometheus \
  --web.console.templates=/etc/prometheus/consoles \
  --web.console.libraries=/etc/prometheus/console_libraries
Restart=always

[Install]
WantedBy=multi-user.target
EOF

cat > /etc/systemd/system/node_exporter.service <<'EOF'
[Unit]
Description=Node Exporter
Wants=network-online.target
After=network-online.target

[Service]
User=node_exporter
Group=node_exporter
Type=simple
ExecStart=/usr/local/bin/node_exporter
Restart=always

[Install]
WantedBy=multi-user.target
EOF

cat > /etc/systemd/system/alertmanager.service <<'EOF'
[Unit]
Description=Alertmanager
Wants=network-online.target
After=network-online.target

[Service]
User=alertmanager
Group=alertmanager
Type=simple
ExecStart=/usr/local/bin/alertmanager \
  --config.file=/etc/alertmanager/alertmanager.yml \
  --storage.path=/var/lib/alertmanager
Restart=always

[Install]
WantedBy=multi-user.target
EOF

##############################################################################
# 10. START SERVICES
##############################################################################

echo "[10/10] Enabling and starting services..."
systemctl daemon-reload
systemctl enable prometheus node_exporter alertmanager
systemctl start prometheus
systemctl start node_exporter
systemctl start alertmanager

##############################################################################
# FINAL OUTPUT
##############################################################################

echo "========================================"
echo "Prometheus stack installation complete!"
echo "========================================"
echo "Prometheus UI:   http://<YOUR_SERVER_IP>:9090"
echo "Alertmanager UI: http://<YOUR_SERVER_IP>:9093"
echo "Node Exporter:   http://<YOUR_SERVER_IP>:9100/metrics"
echo ""
echo "IMPORTANT:"
echo "- Replace placeholder config files with your full SOC lab configs"
echo "- Restart services after any config changes"
echo ""
echo "Useful commands:"
echo "  sudo systemctl status prometheus --no-pager -l"
echo "  sudo systemctl status node_exporter --no-pager -l"
echo "  sudo systemctl status alertmanager --no-pager -l"
echo "========================================"