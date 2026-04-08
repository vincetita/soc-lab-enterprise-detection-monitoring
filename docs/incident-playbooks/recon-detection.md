

# Incident Playbook: Reconnaissance Detection (Nmap Scan)

## 1. Overview

This playbook describes how to detect, analyze, and respond to **reconnaissance activity** using Nmap within the SOC lab.

Reconnaissance is typically the **first stage of an attack lifecycle**, where the attacker gathers information about the target system.

---

## 2. Attack Description

Reconnaissance involves:

- scanning ports
- identifying services
- mapping network structure

### Tool Used in Lab

- Nmap (Kali Linux)

---

## 3. MITRE ATT&CK Mapping

| Technique | ID |
|----------|----|
| Active Scanning | T1595 |
| Network Service Discovery | T1046 |

---

## 4. Indicators of Compromise (IOCs)

- multiple port probes from a single IP
- sequential or randomized port access
- short time interval between connection attempts
- unusual scanning patterns

---

## 5. Detection Sources

### 5.1 Security Onion (PRIMARY)

- detects port scanning patterns
- identifies scanning behavior across multiple ports

---

### 5.2 Prometheus

- slight increase in network traffic
- potential CPU/network usage changes

---

### 5.3 Wazuh

- minimal detection (depending on configuration)
- may log connection attempts

---

### 5.4 Nagios

- services remain UP
- no availability issues

---

## 6. Detection Workflow

1. Nmap scan initiated from Kali  
2. Target receives multiple port probes  
3. Security Onion detects scan pattern  
4. Prometheus reflects traffic changes  
5. Wazuh may log events  
6. Nagios confirms services remain available  

---

## 7. Analysis Steps

### Step 1: Identify Source

- determine attacker IP
- verify repeated probing behavior

---

### Step 2: Analyze Pattern

- number of ports scanned
- scan type (SYN, full, aggressive)

---

### Step 3: Correlate Evidence

- Security Onion alerts
- Prometheus metrics
- Wazuh logs (if available)

---

### Step 4: Assess Intent

- reconnaissance vs targeted probing
- scope of scan (single host vs network)

---

## 8. Response Actions

### Immediate

- monitor attacker activity
- optionally block IP if persistent

---

### Short-Term

- enable IDS/IPS rules
- increase logging sensitivity

---

### Long-Term

- network segmentation
- firewall rules to limit exposure
- reduce open ports

---

## 9. Evidence Collection

Collect:

- Nmap scan logs
- Security Onion alerts
- Prometheus metrics
- network traffic captures (if available)

---

## 10. False Positives

Possible sources:

- vulnerability scanners
- internal network scans
- monitoring tools

---

## 11. Severity Assessment

| Factor | Level |
|------|------|
| Frequency | Medium |
| Impact | Low |
| Risk | Medium |

---

## 12. Timeline Example

1. 10:00 → scan starts  
2. 10:01 → Security Onion detects scan  
3. 10:02 → Prometheus shows network activity  
4. 10:03 → analyst correlates findings  

---

## 13. Lessons Learned

- reconnaissance is often silent but critical
- early detection prevents escalation
- network monitoring is essential

---

## 14. Interview Talking Point

> I simulated reconnaissance using Nmap and observed how Security Onion detected scan patterns while Prometheus showed slight network impact. I correlated these observations to identify attacker intent and assess risk.

---

## 15. Key Takeaway

> Reconnaissance is the beginning of an attack —  
> detecting it early gives defenders the advantage.

---