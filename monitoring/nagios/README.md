

# Nagios Monitoring in the SOC Lab

## 1. Overview

Nagios is used in this SOC lab to provide **infrastructure and service-level monitoring**. It answers one of the most fundamental operational questions:

> “Is the system up, and are its services functioning correctly?”

While modern SOC tools focus heavily on detection, **availability monitoring remains critical** because:

- not every incident is malicious
- downtime can mimic attacks
- service health is essential context for investigations

---

## 2. Role of Nagios in the SOC Stack

Nagios operates in the **Availability Monitoring Layer** of the lab.

| Layer | Tool | Responsibility |
|------|------|----------------|
| Availability | Nagios | Host & service health |
| Metrics | Prometheus | Performance trends |
| Detection | Wazuh | Security alerts |
| Network | Security Onion | Traffic visibility |

---

## 3. What Nagios Monitors

### 3.1 Host-Level Monitoring
- ICMP (ping) checks
- Host reachability

### 3.2 Service-Level Monitoring
- SSH (Linux access)
- HTTP/HTTPS (web services)
- Custom TCP ports (e.g., Wazuh dashboard)

### 3.3 State Transitions
Nagios tracks:

- **UP → DOWN**
- **OK → WARNING → CRITICAL**

These transitions are essential for:
- alerting
- troubleshooting
- incident correlation

---

## 4. Why Nagios is Important in a SOC Lab

### 4.1 Differentiating Failures vs Attacks

Example:

| Scenario | Nagios Insight |
|---------|--------------|
| Service down | Infrastructure issue |
| Service up but alerts present | Possible attack |
| Host unreachable | Network or system failure |

---

### 4.2 Context for Security Events

When Wazuh raises an alert:

- Nagios confirms if the system is still reachable
- helps determine impact
- reduces false assumptions

---

## 5. Example Scenario

### SSH Brute Force Attack

#### Observations:

- **Nagios** → SSH service = UP  
- **Wazuh** → Multiple failed login alerts  
- **Security Onion** → SSH traffic visible  
- **Prometheus** → Possible CPU increase  

#### Conclusion:
> The system is under attack, but service availability is unaffected.

---

## 6. Configuration Approach

Nagios configuration in this lab is structured as:

```text
configs/
├── hosts.cfg       → defines monitored systems
├── services.cfg    → defines checks
├── commands.cfg    → defines custom commands
└── nagios.cfg      → includes all config files
