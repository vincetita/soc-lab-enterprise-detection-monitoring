# Architecture Overview

## 1. Executive Summary

This Security Operations Center (SOC) Lab is designed to simulate a **real-world enterprise monitoring and detection environment**. It integrates multiple tools across different layers of visibility to provide a **holistic security monitoring capability**.

The architecture demonstrates how modern SOC environments combine:

- Infrastructure monitoring
- Metrics collection
- Host-based detection
- Network visibility
- Attack simulation
- Correlation and investigation workflows

This lab is intentionally structured to answer a critical question:

> “How does an organization detect, validate, and respond to suspicious activity across multiple systems?”

---

## 2. Architecture Philosophy

The design follows three key principles:

### 2.1 Layered Visibility
Each tool serves a distinct purpose:

| Layer | Tool | Purpose |
|------|------|--------|
| Availability | Nagios | Is the system/service up? |
| Metrics | Prometheus | How is the system performing? |
| Host Detection | Wazuh | What happened on the host? |
| Network Visibility | Security Onion | What happened on the network? |
| Attack Simulation | Kali Linux | Generate controlled adversarial activity |

---

### 2.2 Separation of Concerns

Each component is isolated logically to:

- simplify troubleshooting
- clarify data flow
- reflect real enterprise segmentation
- enable clear documentation for recruiters/interviewers

---

### 2.3 Evidence-Based Security

This lab is not theoretical.

Every scenario produces:
- logs
- alerts
- metrics
- screenshots
- GIF demos

This ensures:
> Detection is **proven**, not just claimed.

---

## 3. Core Components

### 3.1 Attack Layer
- **Kali Linux**
  - Brute force (Hydra)
  - Reconnaissance (Nmap)
  - Web enumeration (Gobuster)

---

### 3.2 Monitored Systems

#### Ubuntu Server
- SSH service (attack target)
- Node exporter (Prometheus)
- Monitored by Nagios
- Logs forwarded to Wazuh

#### Windows Client (Domain-Joined)
- Generates authentication logs
- Event ID 4625 (failed logon)
- Integrated with Active Directory

---

### 3.3 Monitoring & Detection Stack

#### Nagios (Availability Monitoring)
- Host checks (ICMP)
- Service checks (SSH, HTTP)
- Alert transitions

#### Prometheus (Metrics Monitoring)
- Time-series data
- CPU, memory, disk metrics
- Alert rules (threshold-based)

#### Wazuh (SIEM / HIDS)
- Log collection
- Detection rules
- MITRE ATT&CK mapping
- Alert correlation

#### Security Onion (Network Monitoring)
- Traffic inspection
- Detection validation
- Packet-level visibility

---

## 4. Data Flow (High-Level)

```text
Kali (Attack)
   ↓
Ubuntu / Windows (Targets)
   ↓
Logs → Wazuh
Metrics → Prometheus
Availability → Nagios
Traffic → Security Onion
