# SOC Lab Monitoring Strategy

## 1. Overview

This document defines the **monitoring strategy** used in the SOC Lab.

The goal is to achieve **full observability** across:

- infrastructure
- applications
- network activity
- security events

---

## 2. Monitoring Philosophy

The strategy is based on **layered visibility**:

> No single tool provides complete insight —  
> multiple perspectives are required to understand an incident.

---

## 3. Monitoring Layers

| Layer | Tool | Purpose |
|------|------|--------|
| Availability | Nagios | Service uptime & checks |
| Metrics | Prometheus | Performance & system health |
| Logs | Wazuh | Event detection & SIEM |
| Network | Security Onion | Traffic & intrusion detection