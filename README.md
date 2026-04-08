# SOC Lab – Detection, Monitoring & Incident Response

## Overview

This project simulates a **real-world Security Operations Center (SOC)** environment, demonstrating:

- Attack Simulation (Hydra, Nmap, Gobuster)
- Detection (Wazuh, Sigma)
- Monitoring (Prometheus, Nagios)
- Network Analysis (Security Onion)
- Cross-Tool Correlation

---

## Key Capabilities

✔ Detect brute force, reconnaissance, and web enumeration  
✔ Correlate logs, metrics, and network data  
✔ Monitor system health in real time  
✔ Build incident timelines like a real SOC analyst  

---

## Architecture

See full architecture:

An enterprise-style SOC lab portfolio that demonstrates attack simulation, detection, correlation, uptime monitoring, metrics, and incident reporting in one recruiter-friendly repository.

## What is new in the elite v8 version

- Live demo recording pipeline for terminal, browser, and dashboard walkthroughs
- Real embedded Prometheus-style SVG charts for GitHub Pages
- MITRE ATT&CK mapping section for major scenarios
- SOC analyst interview Q&A section
- Case-study style incident reports
- Custom domain support with `vincentita.dev`

## Core stack

- **Kali Linux** for attack simulation
- **Ubuntu Server** as the Linux monitoring and attack target
- **Windows client** for authentication and endpoint telemetry
- **Wazuh** for host detections and alerting
- **Security Onion** for network-centric visibility
- **Nagios** for uptime and service monitoring
- **Prometheus** for metrics, trends, and alerting

## Fast navigation

- `architecture/` — high-level design and system relationships
- `monitoring/` — Nagios and Prometheus documentation and configs
- `detections/` — Wazuh, Sigma, and cross-tool correlation notes
- `attacks/` — brute force, reconnaissance, and web enumeration evidence
- `docs/incident-reports/` — recruiter-ready case-study writeups
- `scripts/demo-pipeline/` — record terminal/browser sessions and convert them to GIF
- `site/` — polished GitHub Pages portfolio website

## Publishing

Push the repository to GitHub, then publish GitHub Pages from the `site/` folder or move the site content to the repo root if you prefer a root deployment strategy.

The site already includes a `CNAME` file for the custom domain:

```text
vincentita.dev
```
