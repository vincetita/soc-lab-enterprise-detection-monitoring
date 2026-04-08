# Incident Report 03 – Web Enumeration Against Internal Service

## Executive Summary

A web enumeration scenario was executed using Gobuster to demonstrate how path discovery attempts can be documented through host logs, network evidence, and monitoring context.

## Environment

- Source: Kali Linux
- Target: Internal web service
- Technique: Directory and endpoint enumeration

## Timeline

### Initial activity
Gobuster was executed with a wordlist against the target web service.

### Potential evidence
The main evidence sources for this case are:
- web server logs
- Security Onion network observations
- Prometheus metrics if request behavior or system usage changed
- Nagios service availability checks

## MITRE ATT&CK Mapping

- T1595.003 – Wordlist Scanning

## Analyst Assessment

This case is useful because it connects web exposure, network monitoring, and service availability. It also gives a good bridge into application security discussions.

## Recommended portfolio evidence

- Gobuster screenshot or GIF
- Web log snippet
- Network evidence screenshot
- Prometheus metrics view during the request burst
