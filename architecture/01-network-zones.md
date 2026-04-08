
# Network Zones & Segmentation Strategy

## 1. Purpose of Network Segmentation

Network segmentation is a foundational principle in both **enterprise IT architecture** and **Security Operations Centers (SOC)**.

In this SOC lab, segmentation is used to:

- isolate different traffic types
- simulate real-world enterprise environments
- improve visibility and troubleshooting
- clearly distinguish between **benign** and **malicious** traffic flows

---

## 2. High-Level Zone Design

The lab is divided into logical zones rather than relying on a flat network.

```text
[ Internet / NAT ]
        │
        ▼
[ Management Zone ]
        │
        ▼
[ Internal SOC Lab Network ]
        │
 ┌───────────────┬───────────────┐
 ▼               ▼               ▼
Attack Zone   Target Zone   Monitoring Zone
(Kali)        (Ubuntu/Win)  (Wazuh/Nagios/Prometheus/SO)
