# MITRE ATT&CK Mapping

This document maps the SOC lab scenarios to MITRE ATT&CK techniques so the project can be explained in a standard security operations language.

## 1. SSH Brute Force Against Ubuntu

### Summary
Kali is used to generate repeated SSH authentication attempts against the Ubuntu target. Ubuntu logs the failures, Wazuh raises alerts, and Security Onion provides network corroboration.

### MITRE ATT&CK
- **TA0006 – Credential Access**
  - **T1110 – Brute Force**
    - Repeated password guessing against SSH
- **TA0001 – Initial Access**
  - **T1078 – Valid Accounts** *(discussion point only if a valid login ever succeeds in a test case)*

### Defensive observations
- Ubuntu `auth.log` shows repeated failed login attempts
- Wazuh can surface repeated authentication failures and escalation logic
- Security Onion can confirm SSH traffic patterns
- Nagios and Prometheus add operational context by showing whether SSH remained up and whether resource use changed during the event

## 2. Nmap Reconnaissance

### Summary
Kali performs scanning to enumerate hosts, ports, and reachable services in the lab.

### MITRE ATT&CK
- **TA0043 – Reconnaissance**
  - **T1595 – Active Scanning**
- **TA0007 – Discovery** *(depending on the exact command scope and interpretation during discussion)*

### Defensive observations
- Security Onion is useful for surfacing scan patterns and traffic behavior
- Nagios provides a clean service inventory discussion point
- This scenario is excellent for explaining how defenders can detect suspicious activity before exploitation begins

## 3. Web Enumeration

### Summary
Gobuster is used to enumerate directories or endpoints on a target web service.

### MITRE ATT&CK
- **TA0043 – Reconnaissance**
  - **T1595.003 – Wordlist Scanning**
- **TA0007 – Discovery** *(discussion-oriented mapping depending on context)*

### Defensive observations
- Web server logs can show repeated requests and path discovery attempts
- Security Onion can provide corroborating network evidence
- Prometheus can show if resource or request behavior changed during the enumeration period

## Interview framing

A strong way to explain MITRE usage in interviews is:

> I use MITRE ATT&CK to translate raw lab activity into a language that security teams already use for detections, triage, and reporting. It makes the portfolio easier to evaluate and shows that I think in terms of techniques, not just tools.
