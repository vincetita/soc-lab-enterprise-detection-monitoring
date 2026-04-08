# Incident Report 01 – SSH Brute Force Against Ubuntu

## Executive Summary

A controlled brute-force simulation was launched from the Kali node against the Ubuntu SSH service. The objective was to demonstrate how repeated authentication failures are recorded, detected, and correlated across the lab.

## Environment

- Source: Kali Linux
- Target: Ubuntu Server
- Service: SSH
- Detection tools: Wazuh, Security Onion
- Monitoring context: Nagios, Prometheus

## Timeline

### Initial activity
The attack was initiated using Hydra against the Ubuntu SSH service.

### Host evidence
Ubuntu generated repeated failed authentication events in `auth.log`.

### Detection evidence
Wazuh raised alerts related to repeated authentication failures. These alerts formed the main host-based security evidence for the case.

### Network evidence
Security Onion provided network visibility showing SSH activity between the source and target nodes.

### Operational context
Nagios was used to confirm that the SSH service remained reachable during the scenario. Prometheus added performance context to show whether there was notable CPU, memory, or service impact.

## MITRE ATT&CK Mapping

- T1110 – Brute Force

## Analyst Assessment

This was a successful demonstration of how a simple but common attack can be represented as a multi-source investigation story. The case is especially useful for interviews because it is easy to explain and closely matches real SOC authentication monitoring tasks.

## Recommended portfolio evidence

- Hydra terminal screenshot or GIF
- Ubuntu failed login screenshot or excerpt
- Wazuh alert screenshot
- Security Onion hunt screenshot
- Nagios SSH service screenshot
- Prometheus metrics chart around the event window

## Lessons learned

The strongest value came from correlation rather than from any single dashboard. The scenario clearly showed the importance of linking attacker activity, system logs, network observations, and monitoring context.
