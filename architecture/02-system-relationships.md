

# System Relationships & Data Flow

## 1. Purpose of This Document

This section explains how all systems in the SOC lab **interact with each other**, both functionally and from a data-flow perspective.

The goal is to answer:

> “How do all these tools work together during an attack and detection process?”

This is critical for:
- SOC analyst thinking
- incident investigation
- explaining architecture in interviews

---

## 2. High-Level System Interaction

```text
Kali (Attacker)
   ↓
Targets (Ubuntu / Windows)
   ↓
Monitoring Stack (Wazuh / Security Onion / Prometheus / Nagios)
   ↓
SOC Analyst (You)
