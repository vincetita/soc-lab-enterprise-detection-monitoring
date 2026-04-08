
# Incident Playbook: SSH Brute Force Attack

## 1. Overview

This playbook describes how to detect, analyze, and respond to an **SSH brute force attack** within the SOC lab.

This is one of the most common real-world attack types and serves as a core demonstration scenario.

---

## 2. Attack Description

An SSH brute force attack involves:

- repeated login attempts
- use of username/password wordlists
- high-frequency authentication failures

### Tool Used in Lab

- Hydra (Kali Linux)

---

## 3. MITRE ATT&CK Mapping

| Technique | ID |
|----------|----|
| Brute Force | T1110 |
| Valid Accounts (if successful) | T1078 |

---

## 4. Indicators of Compromise (IOCs)

- multiple failed login attempts
- repeated connections to port 22
- authentication logs filled rapidly
- same source IP across attempts

---

## 5. Detection Sources

### 5.1 Wazuh (PRIMARY)

- detects failed login attempts
- aggregates authentication events

Example:

```bash
Failed password for invalid user admin from 192.168.117.130


### 5.2 Security Onion
detects repeated SSH connections
shows traffic pattern
### 5.3 Prometheus
CPU spikes due to login attempts
### 5.4 Nagios
SSH service remains UP

## 6. Detection Workflow
Hydra executes attack from Kali
Ubuntu logs authentication failures
Wazuh ingests and alerts
Security Onion observes traffic pattern
Prometheus reflects system load
Nagios confirms service availability

## 7. Analysis Steps

Step 1: Identify Source
check IP address of attacker
confirm repeated attempts

Step 2: Validate Pattern
high frequency of login attempts
same username variations

Step 3: Correlate Tools
Wazuh alerts
Security Onion traffic
Prometheus metrics

Step 4: Assess Impact
was access gained?
system performance affected?

## 8. Response Actions
Immediate
block attacker IP (firewall)
disable SSH temporarily (if needed)
alert administrator
Short-Term
enforce strong passwords
enable account lockout policies
reduce SSH exposure
Long-Term
implement fail2ban
use SSH keys instead of passwords
restrict access via IP whitelisting

## 9. Evidence Collection

Collect:

authentication logs (/var/log/auth.log)
Wazuh alert screenshots
Security Onion traffic view
Prometheus CPU graphs
## 10. False Positives

Possible but unlikely:

legitimate user entering wrong password multiple times

## 11. Severity Assessment
Factor	Level
Frequency	High
Impact	Medium
Risk	High

## 12. Timeline Example

10:00 → attack begins
10:01 → Wazuh alerts triggered
10:02 → Security Onion detects pattern
10:03 → Prometheus shows CPU spike

## 13. Lessons Learned
brute force is easy to detect but noisy
correlation improves confidence
prevention is more effective than reaction

## 14. Interview Talking Point

I simulated an SSH brute force attack using Hydra and detected it through Wazuh logs, Security Onion network analysis, and Prometheus metrics. I correlated these signals to build a full incident picture and proposed mitigation strategies like fail2ban and SSH key authentication.

## 15. Key Takeaway

Detection is only the first step —
understanding and responding completes the job.