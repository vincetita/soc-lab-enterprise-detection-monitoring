# Incident Report 02 – Nmap Reconnaissance Activity

## Executive Summary

A controlled Nmap scan was executed from Kali to demonstrate how pre-attack reconnaissance can be documented as suspicious discovery activity in the SOC lab.

## Environment

- Source: Kali Linux
- Target scope: Internal lab network
- Focus: Host discovery, open ports, service exposure

## Timeline

### Initial activity
Nmap was run to identify reachable systems and open services in the environment.

### Network evidence
Security Onion provided the clearest opportunity for scan-centric visibility and investigation.

### Monitoring context
Nagios was used as a reference point for expected service exposure. This helps explain the difference between known monitored services and suspicious discovery activity initiated by an attacker node.

### Detection discussion
Recon is a valuable story because it lets the analyst discuss suspicious activity before any exploitation step occurs.

## MITRE ATT&CK Mapping

- T1595 – Active Scanning

## Analyst Assessment

This case helps demonstrate early-warning thinking. It shows that defensive value does not begin only when an attacker gains access. Discovery behavior itself can be an important signal.

## Recommended portfolio evidence

- Nmap terminal screenshot or GIF
- Security Onion evidence of scan traffic
- List of known monitored services for comparison
- Short narrative explaining why the activity was suspicious in context
