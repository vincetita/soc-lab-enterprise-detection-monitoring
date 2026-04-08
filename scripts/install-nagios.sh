
#!/bin/bash
##############################################################################
# SOC LAB - NAGIOS INSTALLATION SCRIPT
# File: install-nagios.sh
#
# Purpose:
# Automated installation of Nagios Core on Ubuntu for SOC lab
#
# Tested on:
# - Ubuntu Server 22.04 / 24.04 (with minor adjustments)
#
# Run as:
# sudo bash install-nagios.sh
##############################################################################

set -e

echo "=============================="
echo "Starting Nagios Installation..."
echo "=============================="

##############################################################################
# 1. UPDATE SYSTEM
##############################################################################

echo "[1/8] Updating system..."
apt update && apt upgrade -y

##############################################################################
# 2. INSTALL DEPENDENCIES
##############################################################################

echo "[2/8] Installing dependencies..."
apt install -y \
  apache2 \
  php \
  php-gd \
  libapache2-mod-php \
  build-essential \
  libgd-dev \
  unzip \
  wget \
  curl \
  openssl \
  libssl-dev \
  daemon \
  ca-certificates

##############################################################################
# 3. CREATE NAGIOS USER AND GROUP
##############################################################################

echo "[3/8] Creating Nagios user..."
useradd nagios || true
groupadd nagcmd || true
usermod -aG nagcmd nagios
usermod -aG nagcmd www-data

##############################################################################
# 4. DOWNLOAD NAGIOS CORE
##############################################################################

echo "[4/8] Downloading Nagios..."
cd /tmp
wget https://assets.nagios.com/downloads/nagioscore/releases/nagios-4.5.9.tar.gz
tar -xzf nagios-4.5.9.tar.gz
cd nagios-4.5.9

##############################################################################
# 5. COMPILE AND INSTALL
##############################################################################

echo "[5/8] Compiling Nagios..."
./configure --with-command-group=nagcmd
make all

echo "[5/8] Installing binaries..."
make install
make install-init
make install-commandmode
make install-config
make install-webconf

##############################################################################
# 6. INSTALL NAGIOS PLUGINS
##############################################################################

echo "[6/8] Installing plugins..."
cd /tmp
wget https://nagios-plugins.org/download/nagios-plugins-2.4.6.tar.gz
tar -xzf nagios-plugins-2.4.6.tar.gz
cd nagios-plugins-2.4.6

./configure --with-nagios-user=nagios --with-nagios-group=nagios
make
make install

##############################################################################
# 7. CONFIGURE WEB ACCESS
##############################################################################

echo "[7/8] Configuring Apache..."

a2enmod rewrite
a2enmod cgi

htpasswd -c /usr/local/nagios/etc/htpasswd.users nagiosadmin <<EOF
nagiosadmin
EOF

systemctl restart apache2

##############################################################################
# 8. ENABLE AND START SERVICES
##############################################################################

echo "[8/8] Starting Nagios..."

systemctl enable nagios
systemctl start nagios

##############################################################################
# FINAL OUTPUT
##############################################################################

echo "======================================="
echo "Nagios installation complete!"
echo "======================================="

echo "Access Nagios Web UI:"
echo "http://<YOUR_SERVER_IP>/nagios"

echo ""
echo "Login credentials:"
echo "Username: nagiosadmin"
echo "Password: nagiosadmin"

echo ""
echo "IMPORTANT:"
echo "- Change password immediately after login"
echo "- Verify configs before production use"
echo ""
echo "======================================="