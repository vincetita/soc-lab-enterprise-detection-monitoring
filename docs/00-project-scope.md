
# SOC Lab Project Scope

## 1. Project Overview

This project presents the design, implementation, and operation of a **Security Operations Center (SOC) Lab** built in a controlled virtualized environment.

The objective is to simulate real-world cyber attack scenarios and demonstrate how modern SOC tools:

- detect threats
- monitor infrastructure
- correlate events
- support incident response

---

## 2. Project Goal

The primary goal is to build a **fully observable security environment** that enables:

- attack simulation (offensive perspective)
- detection and alerting (defensive perspective)
- cross-tool correlation (analyst perspective)

---

## 3. Core Objectives

### 3.1 Monitoring

Ensure visibility into system health and availability using:

- Nagios → uptime & service monitoring
- Prometheus → metrics and performance tracking

---

### 3.2 Detection

Identify malicious behavior through:

- Wazuh (SIEM + endpoint security)
- Sigma rules (standardized detections)
- Security Onion (network-based detection)

---

### 3.3 Attack Simulation

Simulate realistic attack scenarios:

- SSH brute force (Hydra)
- Network reconnaissance (Nmap)
- Web enumeration (Gobuster)

---

### 3.4 Correlation

Correlate events across tools to reconstruct incidents:

- logs (Wazuh)
- network traffic (Security Onion)
- metrics (Prometheus)
- availability (Nagios)

---

## 4. Scope Boundaries

### Included

- virtual lab environment (VMware-based)
- Linux and Windows systems
- monitoring, detection, and attack simulation
- documentation and reproducibility
- automation scripts

---

### Excluded

- production deployment
- real-world internet exposure
- advanced threat emulation (APT-level tooling)
- external SOC integrations (SIEM cloud platforms)

---

## 5. Lab Environment

### Infrastructure

- Host: Windows 11 (32GB RAM)
- Virtualization: VMware Workstation

---

### Systems

| Role | System |
|------|--------|
| Attacker | Kali Linux |
| Target | Ubuntu Server |
| Client | Windows 11 |
| SIEM | Wazuh |
| Network Monitoring | Security Onion |
| Monitoring | Nagios, Prometheus |

---

## 6. Key Features

### 6.1 End-to-End Visibility

From attack → detection → alert → correlation

---

### 6.2 Multi-Layer Monitoring

| Layer | Tool |
|------|------|
| Host | Wazuh |
| Network | Security Onion |
| Metrics | Prometheus |
| Availability | Nagios |

---

### 6.3 Reproducibility

- documented commands
- automated installation scripts
- consistent configurations

---

### 6.4 Portfolio-Ready Outputs

- screenshots
- GIF demonstrations
- structured documentation
- GitHub-ready repository

---

## 7. Use Cases

### 7.1 Demonstration

- showcase SOC capabilities to recruiters
- demonstrate real attack detection

---

### 7.2 Learning

- understand attack techniques
- practice defensive monitoring
- explore tool integration

---

### 7.3 Interview Preparation

- explain real scenarios
- discuss detection logic
- demonstrate troubleshooting skills

---

## 8. Success Criteria

The lab is considered successful when:

- attacks are executed successfully
- detections are triggered across tools
- monitoring systems reflect activity
- correlation provides a coherent timeline

---

## 9. Future Enhancements

Potential improvements include:

- Grafana dashboards for visualization
- automated alert notifications (email/Slack)
- cloud-based deployment (Azure)
- threat intelligence integration
- SOAR (Security Orchestration) workflows

---

## 10. Key Takeaway

> This SOC lab is not just a collection of tools —  
> it is a **complete security workflow simulation**.

It demonstrates:

- technical depth
- operational thinking
- real-world applicability

---

## 11. Interview Elevator Pitch

> I built a full SOC lab that simulates real cyber attacks and demonstrates how they are detected and analyzed using multiple tools like Wazuh, Security Onion, Prometheus, and Nagios. I focused on correlation across systems to show how an analyst would understand an incident end-to-end.

---