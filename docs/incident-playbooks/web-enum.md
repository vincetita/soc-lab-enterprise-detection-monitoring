
# Incident Playbook: Web Enumeration (Gobuster)

## 1. Overview

This playbook outlines how to detect, analyze, and respond to **web enumeration activity** using Gobuster within the SOC lab.

Web enumeration is a **pre-exploitation phase** where an attacker attempts to discover:

- hidden directories
- login portals
- administrative endpoints
- backup files

---

## 2. Attack Description

Web enumeration involves:

- repeated HTTP requests
- probing for common paths
- testing file extensions
- mapping application structure

### Tool Used in Lab

- Gobuster (Kali Linux)

---

## 3. MITRE ATT&CK Mapping

| Technique | ID |
|----------|----|
| Active Scanning | T1595 |
| File and Directory Discovery | T1083 |

---

## 4. Indicators of Compromise (IOCs)

- high volume of HTTP requests
- repeated requests to non-existent paths (404 responses)
- sequential endpoint probing
- consistent source IP

---

## 5. Detection Sources

### 5.1 Security Onion (PRIMARY)

- detects abnormal HTTP traffic patterns
- identifies request bursts

---

### 5.2 Wazuh

- logs web server activity (Apache logs)
- may highlight repeated requests

---

### 5.3 Prometheus

- CPU/network usage increases
- potential latency spikes

---

### 5.4 Nagios

- HTTP service remains UP

---

## 6. Detection Workflow

1. Gobuster attack initiated from Kali  
2. Target receives repeated HTTP requests  
3. Security Onion detects traffic anomaly  
4. Wazuh logs HTTP requests  
5. Prometheus reflects system load  
6. Nagios confirms service availability  

---

## 7. Analysis Steps

### Step 1: Identify Source

- attacker IP address
- verify request frequency

---

### Step 2: Analyze Pattern

- number of requests
- directories targeted
- HTTP status codes

---

### Step 3: Correlate Evidence

- Security Onion alerts
- Apache access logs
- Prometheus metrics

---

### Step 4: Assess Risk

- sensitive directories discovered?
- potential exploitation path?

---

## 8. Response Actions

### Immediate

- rate-limit incoming requests
- block attacker IP (if necessary)

---

### Short-Term

- monitor logs for escalation
- restrict access to sensitive endpoints

---

### Long-Term

- implement Web Application Firewall (WAF)
- hide unnecessary directories
- enforce authentication controls

---

## 9. Evidence Collection

Collect:

- Apache access logs (`/var/log/apache2/access.log`)
- Gobuster output
- Security Onion alerts
- Prometheus metrics

---

## 10. False Positives

Possible sources:

- legitimate crawlers (rare in isolated lab)
- internal testing tools

---

## 11. Severity Assessment

| Factor | Level |
|------|------|
| Frequency | Medium |
| Impact | Medium |
| Risk | Medium |

---

## 12. Timeline Example

1. 10:00 → enumeration begins  
2. 10:01 → HTTP request burst detected  
3. 10:02 → logs populated  
4. 10:03 → analyst identifies pattern  

---

## 13. Lessons Learned

- enumeration is subtle but critical
- early detection prevents exploitation
- log visibility is essential

---

## 14. Interview Talking Point

> I simulated web enumeration using Gobuster and detected it via Security Onion traffic patterns and Apache logs. I correlated this with system metrics and availability to assess impact and risk.

---

## 15. Key Takeaway

> Enumeration reveals attack surface —  
> controlling visibility reduces risk.

---
