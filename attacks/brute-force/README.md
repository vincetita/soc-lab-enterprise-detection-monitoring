
# SSH Brute Force Attack Simulation (SOC Lab)

## 1. Overview

This section documents the **SSH brute-force attack simulation** performed in the SOC lab using a Kali Linux attacker against a Linux target (Ubuntu server).

The goal of this simulation is to:

- demonstrate a realistic attack scenario
- generate observable security events
- validate detections across multiple tools
- practice SOC-style investigation and correlation

This scenario is one of the most important in the lab because it clearly shows how:

> attack → logs → detection → monitoring → correlation

all connect in a real workflow.

---

## 2. Attack Objective

The attacker attempts to gain unauthorized access by:

- repeatedly trying different passwords
- targeting the SSH service (port 22)
- using an automated tool (Hydra)

This simulates:

- password guessing attacks
- credential abuse attempts
- external intrusion behavior

---

## 3. Lab Setup

### Attacker
- Kali Linux
- IP: 192.168.117.130

### Target
- Ubuntu Server
- IP: 192.168.117.129
- Service: SSH (port 22)

### Monitoring & Detection
- Wazuh → log-based detection
- Security Onion → network monitoring
- Nagios → service availability
- Prometheus → system metrics

---

## 4. Attack Tool: Hydra

Hydra is a fast network logon cracker used for:

- brute-force attacks
- credential testing
- password auditing

---

## 5. Attack Execution

### Command Used

```bash id="hydra-command"
hydra -l root -P /usr/share/wordlists/rockyou.txt ssh://192.168.117.129