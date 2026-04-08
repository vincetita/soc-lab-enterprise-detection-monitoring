
#!/bin/bash
##############################################################################
# SOC LAB - MONITORING VALIDATION SCRIPT
# File: monitoring-tests.sh
#
# Purpose:
# Run basic validation checks across the monitoring stack to confirm that
# monitored systems and key services are reachable.
#
# Use cases:
# - post-install verification
# - before demo / recording
# - after IP or config changes
#
# Run as:
# bash monitoring-tests.sh
##############################################################################

set -u

##############################################################################
# CONFIGURATION
##############################################################################

UBUNTU_IP="192.168.117.129"
WIN11_IP="192.168.117.100"
WAZUH_IP="192.168.117.128"
PROM_IP="192.168.117.127"
NAGIOS_IP="192.168.117.126"
SO_IP="192.168.117.125"
KALI_IP="192.168.117.130"

TIMEOUT=3

##############################################################################
# COLORS
##############################################################################

GREEN="\e[32m"
RED="\e[31m"
YELLOW="\e[33m"
BLUE="\e[34m"
RESET="\e[0m"

##############################################################################
# HELPERS
##############################################################################

print_header() {
  echo -e "\n${BLUE}====================================================${RESET}"
  echo -e "${BLUE}$1${RESET}"
  echo -e "${BLUE}====================================================${RESET}"
}

pass() {
  echo -e "${GREEN}[PASS]${RESET} $1"
}

fail() {
  echo -e "${RED}[FAIL]${RESET} $1"
}

warn() {
  echo -e "${YELLOW}[WARN]${RESET} $1"
}

check_ping() {
  local name="$1"
  local ip="$2"

  if ping -c 2 -W 2 "$ip" >/dev/null 2>&1; then
    pass "$name reachable via ICMP ($ip)"
  else
    fail "$name not reachable via ICMP ($ip)"
  fi
}

check_tcp() {
  local name="$1"
  local ip="$2"
  local port="$3"

  if timeout "$TIMEOUT" bash -c "echo >/dev/tcp/$ip/$port" 2>/dev/null; then
    pass "$name TCP port $port reachable ($ip:$port)"
  else
    fail "$name TCP port $port not reachable ($ip:$port)"
  fi
}

check_http() {
  local name="$1"
  local url="$2"

  if curl -k -s --max-time "$TIMEOUT" -I "$url" >/dev/null 2>&1; then
    pass "$name HTTP/HTTPS reachable ($url)"
  else
    fail "$name HTTP/HTTPS not reachable ($url)"
  fi
}

##############################################################################
# START
##############################################################################

print_header "SOC LAB MONITORING TESTS"

echo "Running connectivity and service checks..."
echo "Timestamp: $(date)"
echo ""

##############################################################################
# 1. HOST REACHABILITY
##############################################################################

print_header "1. HOST REACHABILITY"

check_ping "Ubuntu Server" "$UBUNTU_IP"
check_ping "Windows 11 Client" "$WIN11_IP"
check_ping "Wazuh Server" "$WAZUH_IP"
check_ping "Prometheus Server" "$PROM_IP"
check_ping "Nagios Server" "$NAGIOS_IP"
check_ping "Security Onion" "$SO_IP"
check_ping "Kali Attacker" "$KALI_IP"

##############################################################################
# 2. CRITICAL SERVICE PORTS
##############################################################################

print_header "2. CRITICAL SERVICE PORTS"

# Ubuntu target
check_tcp "Ubuntu SSH" "$UBUNTU_IP" 22
check_tcp "Ubuntu HTTP" "$UBUNTU_IP" 80

# Wazuh
check_tcp "Wazuh Dashboard HTTPS" "$WAZUH_IP" 443
check_tcp "Wazuh Agent Port" "$WAZUH_IP" 1514
check_tcp "Wazuh Enrollment Port" "$WAZUH_IP" 1515

# Prometheus / Alertmanager / Exporter
check_tcp "Prometheus Web UI" "$PROM_IP" 9090
check_tcp "Alertmanager UI" "$PROM_IP" 9093
check_tcp "Prometheus Node Exporter" "$PROM_IP" 9100

# Nagios
check_tcp "Nagios Web UI" "$NAGIOS_IP" 80

# Security Onion
check_tcp "Security Onion HTTPS" "$SO_IP" 443

##############################################################################
# 3. HTTP / HTTPS ENDPOINTS
##############################################################################

print_header "3. HTTP / HTTPS ENDPOINTS"

check_http "Ubuntu Web Service" "http://$UBUNTU_IP"
check_http "Wazuh Dashboard" "https://$WAZUH_IP"
check_http "Prometheus UI" "http://$PROM_IP:9090"
check_http "Alertmanager UI" "http://$PROM_IP:9093"
check_http "Nagios UI" "http://$NAGIOS_IP/nagios"
check_http "Security Onion UI" "https://$SO_IP"

##############################################################################
# 4. EXPORTER CHECKS
##############################################################################

print_header "4. EXPORTER CHECKS"

check_http "Ubuntu Node Exporter" "http://$UBUNTU_IP:9100/metrics"
check_http "Wazuh Node Exporter" "http://$WAZUH_IP:9100/metrics"

# Optional Windows exporter
if curl -s --max-time "$TIMEOUT" "http://$WIN11_IP:9182/metrics" >/dev/null 2>&1; then
  pass "Windows Exporter reachable (http://$WIN11_IP:9182/metrics)"
else
  warn "Windows Exporter not reachable (optional) (http://$WIN11_IP:9182/metrics)"
fi

##############################################################################
# 5. SUMMARY HINTS
##############################################################################

print_header "5. SUMMARY / NEXT ACTIONS"

echo "If any checks failed:"
echo "- verify the IP address"
echo "- verify the target service is running"
echo "- verify firewall / lab network settings"
echo "- verify Nagios / Prometheus configs match the current topology"
echo ""
echo "Useful manual commands:"
echo "  ping -c 4 <ip>"
echo "  ss -tulpn"
echo "  curl -I http://<ip>"
echo "  curl -k -I https://<ip>"
echo "  sudo systemctl status <service> --no-pager -l"
echo ""
echo "Done."