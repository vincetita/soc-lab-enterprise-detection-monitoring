
#!/bin/bash
##############################################################################
# SOC LAB - LAB RESET / CLEANUP SCRIPT
# File: lab-reset.sh
#
# Purpose:
# Restore the SOC lab to a clean and demo-ready state after simulations.
#
# Use cases:
# - after brute-force demo
# - after recon / web-enum test
# - before recording screenshots or GIFs
# - after repeated troubleshooting cycles
#
# IMPORTANT:
# Review each action before using in your environment.
# This script is intentionally conservative and focuses on cleanup, not
# destructive reinstallation.
#
# Run as:
# sudo bash lab-reset.sh
##############################################################################

set -euo pipefail

##############################################################################
# CONFIGURATION
##############################################################################

UBUNTU_LOG="/var/log/auth.log"
APACHE_ACCESS_LOG="/var/log/apache2/access.log"
APACHE_ERROR_LOG="/var/log/apache2/error.log"

RESET_NAGIOS=true
RESET_PROMETHEUS=false
RESET_WAZUH=false
RESTART_WEB=true
RESTART_SSH=true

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

warn() {
  echo -e "${YELLOW}[WARN]${RESET} $1"
}

info() {
  echo -e "${BLUE}[INFO]${RESET} $1"
}

##############################################################################
# ROOT CHECK
##############################################################################

if [[ "${EUID}" -ne 0 ]]; then
  echo -e "${RED}[ERROR]${RESET} Please run as root or with sudo."
  exit 1
fi

##############################################################################
# START
##############################################################################

print_header "SOC LAB RESET / CLEANUP"

info "Starting lab cleanup at: $(date)"
info "Goal: restore a clean state for demos, screenshots, and retesting."

##############################################################################
# 1. RESTART CORE TARGET SERVICES
##############################################################################

print_header "1. RESTART CORE TARGET SERVICES"

if [[ "${RESTART_SSH}" == true ]]; then
  if systemctl restart ssh; then
    pass "SSH service restarted"
  else
    warn "SSH service restart failed or service not present"
  fi
fi

if [[ "${RESTART_WEB}" == true ]]; then
  if systemctl restart apache2; then
    pass "Apache web service restarted"
  else
    warn "Apache restart failed or service not present"
  fi
fi

##############################################################################
# 2. ROTATE / CLEAR HIGH-NOISE DEMO LOGS (OPTIONAL, CONSERVATIVE)
##############################################################################

print_header "2. LOG CLEANUP"

if [[ -f "${UBUNTU_LOG}" ]]; then
  cp "${UBUNTU_LOG}" "${UBUNTU_LOG}.$(date +%F-%H%M%S).bak"
  tail -n 200 "${UBUNTU_LOG}" > "${UBUNTU_LOG}.tmp" || true
  mv "${UBUNTU_LOG}.tmp" "${UBUNTU_LOG}"
  pass "Auth log trimmed to recent entries (backup preserved)"
else
  warn "Auth log not found: ${UBUNTU_LOG}"
fi

if [[ -f "${APACHE_ACCESS_LOG}" ]]; then
  cp "${APACHE_ACCESS_LOG}" "${APACHE_ACCESS_LOG}.$(date +%F-%H%M%S).bak"
  : > "${APACHE_ACCESS_LOG}"
  pass "Apache access log cleared (backup preserved)"
else
  warn "Apache access log not found: ${APACHE_ACCESS_LOG}"
fi

if [[ -f "${APACHE_ERROR_LOG}" ]]; then
  cp "${APACHE_ERROR_LOG}" "${APACHE_ERROR_LOG}.$(date +%F-%H%M%S).bak"
  : > "${APACHE_ERROR_LOG}"
  pass "Apache error log cleared (backup preserved)"
else
  warn "Apache error log not found: ${APACHE_ERROR_LOG}"
fi

##############################################################################
# 3. RESTART MONITORING SERVICES
##############################################################################

print_header "3. RESTART MONITORING SERVICES"

if [[ "${RESET_NAGIOS}" == true ]]; then
  if systemctl restart nagios; then
    pass "Nagios restarted"
  else
    warn "Nagios restart failed or service not present"
  fi
fi

if [[ "${RESET_PROMETHEUS}" == true ]]; then
  if systemctl restart prometheus; then
    pass "Prometheus restarted"
  else
    warn "Prometheus restart failed or service not present"
  fi

  if systemctl restart alertmanager; then
    pass "Alertmanager restarted"
  else
    warn "Alertmanager restart failed or service not present"
  fi

  if systemctl restart node_exporter; then
    pass "Node Exporter restarted"
  else
    warn "Node Exporter restart failed or service not present"
  fi
fi

if [[ "${RESET_WAZUH}" == true ]]; then
  if systemctl restart wazuh-manager; then
    pass "Wazuh manager restarted"
  else
    warn "Wazuh manager restart failed or service not present"
  fi
fi

##############################################################################
# 4. CLEAR TEMP ARTIFACTS (SAFE PATHS ONLY)
##############################################################################

print_header "4. TEMP ARTIFACT CLEANUP"

SAFE_TMP_FILES=(
  "/tmp/hydra.restore"
  "/tmp/nmap-output.txt"
  "/tmp/gobuster-results.txt"
  "/tmp/scan_results.nmap"
  "/tmp/scan_results.gnmap"
  "/tmp/scan_results.xml"
)

for file in "${SAFE_TMP_FILES[@]}"; do
  if [[ -f "${file}" ]]; then
    rm -f "${file}"
    pass "Removed temp artifact: ${file}"
  fi
done

info "Only predefined temporary demo artifacts were removed."

##############################################################################
# 5. OPTIONAL CACHE / STATUS REFRESH NOTES
##############################################################################

print_header "5. STATUS REFRESH NOTES"

echo "Recommended manual refresh steps after reset:"
echo "- Reload Nagios dashboard"
echo "- Reload Prometheus /targets"
echo "- Reload Wazuh alerts page"
echo "- Reload Security Onion dashboards"
echo "- Rerun scripts/monitoring-tests.sh before recording demos"

##############################################################################
# 6. QUICK HEALTH CHECKS
##############################################################################

print_header "6. QUICK HEALTH CHECKS"

SERVICES_TO_CHECK=("ssh" "apache2" "nagios" "prometheus" "alertmanager" "node_exporter" "wazuh-manager")

for svc in "${SERVICES_TO_CHECK[@]}"; do
  if systemctl list-unit-files | grep -q "^${svc}\.service"; then
    if systemctl is-active --quiet "${svc}"; then
      pass "${svc} is active"
    else
      warn "${svc} is installed but not active"
    fi
  fi
done

##############################################################################
# 7. FINAL SUMMARY
##############################################################################

print_header "7. RESET COMPLETE"

echo "Lab reset completed at: $(date)"
echo ""
echo "What was done:"
echo "- restarted core target services where enabled"
echo "- preserved and trimmed/cleared selected high-noise logs"
echo "- restarted selected monitoring services"
echo "- removed safe temporary demo artifacts"
echo "- performed quick service health checks"
echo ""
echo "Recommended next step:"
echo "  bash scripts/monitoring-tests.sh"
echo ""
echo "This helps confirm the lab is ready for:"
echo "- fresh screenshots"
echo "- GIF recording"
echo "- repeat attack simulations"
echo "- recruiter demos"