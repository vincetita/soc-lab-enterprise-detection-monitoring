
# SOC Lab Setup Guide

## 1. Overview

This document provides a **step-by-step setup guide** for building the SOC Lab environment.

The setup is designed to be:

- reproducible
- resource-efficient (32GB RAM constraint)
- logically structured (segmented network)
- production-inspired

---

## 2. Lab Architecture Summary

The SOC lab consists of multiple virtual machines connected via:

- **NAT network** → internet access
- **Host-Only network** → internal SOC communication

---

## 3. System Requirements

### Host Machine

- OS: Windows 11
- RAM: 32 GB
- Storage: ≥ 500 GB recommended
- Virtualization: VMware Workstation Pro

---

### VM Resource Allocation

| VM | RAM | CPU |
|----|-----|-----|
| Security Onion | 12–16 GB | 4–6 cores |
| Wazuh Server | 4 GB | 2 cores |
| Ubuntu Server | 2–4 GB | 2 cores |
| Kali Linux | 2–4 GB | 2 cores |
| Windows 11 Client | 4 GB | 2 cores |

---

## 4. Network Configuration

### 4.1 Network Types

| Network | Purpose |
|--------|--------|
| NAT | internet access |
| Host-Only | internal SOC communication |

---

### 4.2 IP Addressing (Example)

| System | IP |
|--------|----|
| Security Onion | 192.168.117.125 |
| Nagios | 192.168.117.126 |
| Prometheus | 192.168.117.127 |
| Wazuh | 192.168.117.128 |
| Ubuntu Target | 192.168.117.129 |
| Kali Attacker | 192.168.117.130 |
| Windows Client | 192.168.117.100 |

---

### 4.3 Interface Mapping

| Interface | Purpose |
|----------|--------|
| ens33 | NAT |
| ens34 | Host-Only |

---

## 5. Virtual Machine Setup

### 5.1 Create VMs in VMware

Steps:

1. Create new VM
2. Select ISO (Ubuntu, Kali, Windows, etc.)
3. Assign RAM and CPU
4. Add **two network adapters**:
   - Adapter 1 → NAT
   - Adapter 2 → Host-Only

---

### 5.2 Configure Static IP (Linux)

Edit Netplan:

```bash
sudo nano /etc/netplan/00-installer-config.yaml