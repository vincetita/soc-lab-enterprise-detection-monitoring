
# Reconnaissance (Nmap) Simulation in the SOC Lab

## 1. Overview

This section documents the **reconnaissance phase** of an attack using Nmap against targets in the SOC lab.

Reconnaissance is typically the **first phase of an attack lifecycle**, where an attacker gathers information about:

- open ports
- running services
- system versions
- network structure

In this lab, recon activity is simulated to:

- generate network-level evidence
- validate detection in Security Onion
- support correlation with host and monitoring data

---

## 2. Attack Objective

The attacker aims to:

- identify open services on the target
- understand attack surface
- prepare for further exploitation (e.g., brute force)

---

## 3. Lab Setup

### Attacker
- Kali Linux  
- IP: 192.168.117.130  

### Target
- Ubuntu Server  
- IP: 192.168.117.129  

### Monitoring Stack
- Security Onion → network visibility (primary detection)
- Wazuh → optional host-side signals
- Nagios → availability context
- Prometheus → performance impact

---

## 4. Tool Used: Nmap

Nmap (Network Mapper) is used for:

- port scanning
- service discovery
- OS fingerprinting
- network reconnaissance

---

## 5. Attack Execution

### Basic Scan

```bash id="nmap-basic"
nmap 192.168.117.129


### Service Detection Scan
nmap -sV 192.168.117.129

### Aggressive Scan (LAB USE ONLY)
nmap -A 192.168.117.129

⚠️ This is more intensive — use carefully in lab

### Full Port Scan
nmap -p- 192.168.117.129

### Stealth SYN Scan
nmap -sS 192.168.117.129

## 6. Expected Results

Nmap will identify:

open ports (e.g., 22 for SSH, 80 for HTTP)
service versions (if -sV used)
possible OS details (if -A used)

## 7. Evidence Generated

### 7.1 Security Onion (PRIMARY DETECTION)
detects scan behavior
identifies scanning patterns
shows source → destination traffic

###7.2 Wazuh (OPTIONAL SUPPORT)
may detect command execution (if logging enabled)
supports correlation with host activity

### 7.3 Nagios
confirms services remain available
shows no service disruption

### 7.4 Prometheus
may show:
network activity increase
CPU spikes during scan

## 8. Screenshots

Store in:

screenshots/

Recommended:

Nmap output
Security Onion alerts
detected ports/services
correlation views

## 9. GIF Demonstrations

Store in:

gifs/

## Recommended:

scan execution
detection in Security Onion
cross-tool investigation

## 10. Correlation Summary
Tool	Observation
Security Onion	scan activity detected
Wazuh	possible command detection
Nagios	host remains UP
Prometheus	possible resource spike

## 11. Analyst Interpretation

Reconnaissance activity is being performed to identify services and attack surface.
This is typically a precursor to further attacks such as brute force or exploitation.

## 12. Detection Mapping
Technique: Network Service Discovery
MITRE ATT&CK: T1046

## 13. Real-World Relevance

Recon activity is:

common in early attack stages
often automated
detectable at the network layer
sometimes invisible at host level without logging

## 14. Defensive Measures

Immediate Actions
monitor scanning source IP
apply rate limiting or blocking
increase logging visibility
Long-Term Protection
reduce exposed services
use firewalls / segmentation
implement intrusion detection systems
monitor unusual scanning patterns

## 15. Interview Talking Point

If asked:

“How did you simulate reconnaissance?”

Answer:

I used Nmap from a Kali machine to scan the Ubuntu target. I observed the activity in Security Onion, confirmed system availability with Nagios, and used Prometheus to check for any performance impact. This allowed me to correlate reconnaissance behavior across multiple layers.

## 16. Key Takeaway

Reconnaissance is the foundation of most attacks.

Detecting it early provides:

visibility into attacker intent
opportunity to respond before exploitation
critical context for later events