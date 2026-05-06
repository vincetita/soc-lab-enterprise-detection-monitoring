
# Network Zones & Segmentation Strategy

## 1. Purpose of Network Segmentation

Network segmentation is a foundational principle in both **enterprise IT architecture** and **Security Operations Centers (SOC)**.

In this SOC lab, segmentation is used to:

- isolate different traffic types
- simulate real-world enterprise environments
- improve visibility and troubleshooting
- clearly distinguish between **benign** and **malicious** traffic flows

---

## 2. High-Level Zone Design

The lab is divided into logical zones rather than relying on a flat network.


## SOC Monitoring Network

Host-Only: 192.168.117.0/24

| System | IP | Role |
|--------|----|------|
| Security Onion | 192.168.117.10 | Network Monitoring |
| Nagios / Prometheus | 192.168.117.30 | Monitoring |
| Wazuh | 192.168.117.50 | SIEM |
| Kali | 192.168.117.129 | Attacker |
| DC01 | 192.168.117.130 | Domain Controller |
| Win11 Client | 192.168.117.100 | Domain Client |

---

## Internet Network (NAT)

| System | IP |
|--------|----|
| Win11 Client | 192.168.20.133 |

---

## Prometheus Endpoints

| Service | Address |
|--------|--------|
| Prometheus UI | 192.168.117.30:9090 |
| Node Exporter | 192.168.117.30:9100 |
| Windows Exporter | 192.168.20.140:9182 |

---

## Key Insight

> The separation of NAT and Host-Only ensures realistic enterprise segmentation.