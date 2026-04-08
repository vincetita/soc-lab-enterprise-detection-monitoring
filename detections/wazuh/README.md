
# Wazuh Detection Engineering in the SOC Lab

## 1. Overview

Wazuh is the primary **host-based detection and log analysis platform** in this SOC lab. It functions as the SIEM/HIDS layer for collecting, parsing, correlating, and alerting on security-relevant events across Linux and Windows systems.

In this environment, Wazuh is used to answer questions such as:

- What exactly happened on the host?
- Which logs support the alert?
- Was the activity benign, suspicious, or clearly malicious?
- Which MITRE ATT&CK techniques are relevant?
- How do host events correlate with network and monitoring data?

This makes Wazuh one of the most important components in the lab because it connects raw log data to analyst-facing detections.

---

## 2. Role of Wazuh in the SOC Stack

| Layer | Tool | Responsibility |
|------|------|----------------|
| Availability | Nagios | Host & service checks |
| Metrics | Prometheus | Performance trends |
| Detection | Wazuh | Host-based security alerts |
| Network | Security Onion | Traffic visibility |

Wazuh provides the **security interpretation layer** for the lab.

Nagios may show a service is up.  
Prometheus may show CPU increase.  
Security Onion may show suspicious traffic.  
But Wazuh answers:

> “What does the host itself say happened?”

---

## 3. What Wazuh Monitors in This Lab

### 3.1 Linux (Ubuntu Server)
Wazuh monitors log sources such as:

- `/var/log/auth.log`
- system logs
- service-related logs
- authentication failures
- suspicious process or command execution
- agent status and integrity events

### 3.2 Windows Client
Wazuh is used to ingest Windows event data including:

- failed logons
- authentication activity
- security event logs
- endpoint telemetry where configured

A key example in this lab is:

- **Event ID 4625** → failed logon

---

## 4. Detection Goals in This Lab

Wazuh is configured and documented to support these main detection themes:

### 4.1 SSH Brute Force Detection
Example attack:
- Kali uses Hydra against Ubuntu SSH

Expected evidence:
- multiple failed login events
- repeated authentication errors
- alert escalation in Wazuh

---

### 4.2 Reconnaissance-Related Detection
Example attack:
- Kali performs Nmap discovery/scanning

Expected evidence:
- follow-on service or log artifacts
- correlation with network monitoring
- potential custom rules for suspicious patterns

---

### 4.3 Windows Authentication Monitoring
Example activity:
- failed login attempts on Windows endpoint

Expected evidence:
- Event ID 4625
- repeated failed logins
- rule-based detection for auth abuse patterns

---

## 5. Why Wazuh Matters in This SOC Lab

A SOC lab without strong log-based detection is incomplete.

Wazuh is included because it demonstrates:

- log analysis
- detection engineering
- host-based monitoring
- alert triage
- rule tuning
- MITRE ATT&CK mapping

This moves the lab beyond “tool installation” into real SOC thinking.

---

## 6. Detection Workflow

A typical Wazuh workflow in this lab looks like this:

### Step 1: Activity occurs
- brute force
- recon
- login failures
- suspicious host behavior

### Step 2: Logs are generated
- Linux auth logs
- Windows security events
- service/application logs

### Step 3: Wazuh ingests the data
- via local agent / manager pipeline

### Step 4: Rules evaluate the event
- built-in rules
- custom rules
- severity assigned

### Step 5: Alert appears
- analyst reviews event
- raw log context examined
- MITRE mapping referenced
- evidence correlated with Prometheus / Nagios / Security Onion

---

## 7. Example Scenario: SSH Brute Force

### Attack
Kali launches repeated SSH login attempts against Ubuntu.

### Wazuh Observation
Wazuh detects repeated authentication failures from the target logs.

### Supporting Context
- **Nagios** confirms SSH service still reachable
- **Prometheus** may show system load increase
- **Security Onion** confirms SSH network activity

### Analyst Conclusion
> Wazuh provides the host-side evidence that the brute-force activity is real and not merely suspected from network traffic alone.

---

## 8. Detection Engineering Approach

This lab includes both:

- default Wazuh rule capability
- custom rule placeholders for project-specific detection logic

Files:
```text id="xj0f6o"
rules/
├── custom_bruteforce_rule.xml
└── recon_rule.xml