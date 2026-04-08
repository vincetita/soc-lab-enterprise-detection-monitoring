
# Prometheus Monitoring in the SOC Lab

## 1. Overview

Prometheus is used in this SOC lab to provide **metrics-based monitoring and time-series analysis**.

While Nagios answers:
> “Is the system up?”

Prometheus answers:
> “How is the system behaving over time?”

This distinction is critical in modern SOC environments, where **performance trends and anomalies** often reveal early signs of incidents.

---

## 2. Role of Prometheus in the SOC Stack

Prometheus operates in the **Metrics Monitoring Layer**.

| Layer | Tool | Responsibility |
|------|------|----------------|
| Availability | Nagios | Uptime & service checks |
| Metrics | Prometheus | Performance & trends |
| Detection | Wazuh | Security alerts |
| Network | Security Onion | Traffic visibility |

---

## 3. Core Capabilities

### 3.1 Time-Series Metrics
Prometheus stores data as time-series:

- CPU usage over time
- memory consumption trends
- disk usage patterns
- network metrics

---

### 3.2 Pull-Based Architecture

Prometheus **scrapes** targets:

```text
Prometheus → Node Exporter → Metrics
