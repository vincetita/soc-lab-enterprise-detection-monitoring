
# Sigma Detection Content in the SOC Lab

## 1. Overview

Sigma is included in this SOC lab to demonstrate **detection engineering awareness beyond one vendor or one tool**.

Where Wazuh provides live host-based detections inside the running lab, Sigma provides a **portable rule language** that expresses detection logic in a platform-agnostic way.

This is valuable because modern SOC work is not only about reviewing alerts. It is also about:

- understanding detection logic
- writing reusable content
- translating rules between platforms
- documenting why a rule exists
- aligning detections to attacker behavior

---

## 2. Why Sigma Matters in This Lab

Sigma shows that the lab is not only operational, but also detection-oriented.

It demonstrates that you can think in terms of:

- event patterns
- detection conditions
- false-positive considerations
- log source requirements
- MITRE ATT&CK mapping
- portability across SIEMs and analytics platforms

This is especially useful in interviews because Sigma is recognized as a strong signal of **SOC maturity and detection engineering mindset**.

---

## 3. Role of Sigma in the SOC Stack

| Function | Tool |
|---------|------|
| Live log analysis | Wazuh |
| Portable detection logic | Sigma |
| Network validation | Security Onion |
| Operational context | Nagios / Prometheus |

Sigma is not the primary real-time engine in this lab.  
Instead, it is the **detection design layer**.

That means:

- Wazuh shows detections happening
- Sigma shows how detection logic can be abstracted and generalized

---

## 4. What Sigma Covers in This Lab

The Sigma content in this repository focuses on realistic, understandable use cases that align with the rest of the SOC lab.

### 4.1 Windows Failed Logons
Example use case:
- repeated authentication failures
- suspicious login attempts
- Event ID 4625

### 4.2 Reconnaissance / Discovery Activity
Example use case:
- host-side evidence of discovery commands
- suspicious command execution where logging allows it

These use cases were chosen because they are:

- relevant to SOC interviews
- easy to explain
- strongly connected to the attack simulations and detections in the lab

---

## 5. Why Portable Detection Logic Is Important

In real environments, detection content often needs to move across tools.

Examples:
- Sigma → SIEM query
- Sigma → EDR analytics
- Sigma → log pipeline adaptation

A good analyst or detection engineer should be able to explain:

- what the rule looks for
- why it matters
- where it can fail
- how it could be tuned

This repository uses Sigma to show that capability.

---

## 6. Detection Engineering Goals

The Sigma rules in this lab are designed to be:

- readable
- logically scoped
- easy to explain
- connected to real attacker behaviors
- suitable for future adaptation

This is more important than writing overly complex rules with no clear operational value.

---

## 7. Relationship to Wazuh

Sigma and Wazuh complement each other.

### Wazuh
- runs in the live lab
- ingests and evaluates events
- produces alerts in dashboards

### Sigma
- documents detection logic in portable form
- supports reasoning and translation
- improves the portfolio value of the project

Together they show both:
- practical implementation
- detection design understanding

---

## 8. Example Workflow

### Scenario
A Windows system generates repeated failed logon events.

### In the lab
- Wazuh can collect and alert on the events
- Nagios confirms the system remains reachable
- Sigma expresses the same logic in portable detection form

### Analyst value
This shows that the detection can be:
- observed
- explained
- reused

---

## 9. Rule Storage

Files:
```text id="sigma-rules-structure"
rules/
├── windows_failed_logon.yml
└── recon_activity.yml
