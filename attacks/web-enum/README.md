
# Web Enumeration Simulation (Gobuster) in the SOC Lab

## 1. Overview

This section documents the **web enumeration phase** of an attack using Gobuster against a web service hosted in the SOC lab.

Web enumeration is used by attackers to:

- discover hidden directories and endpoints
- identify admin panels or login pages
- map application structure
- prepare for exploitation

This simulation demonstrates how seemingly harmless requests can:

- generate detectable patterns
- increase system load
- expose sensitive paths

---

## 2. Attack Objective

The attacker aims to:

- discover hidden directories (e.g., /admin, /login, /backup)
- identify accessible endpoints
- understand web application structure

---

## 3. Lab Setup

### Attacker
- Kali Linux  
- IP: 192.168.117.130  

### Target
- Ubuntu Server (Web service enabled)  
- IP: 192.168.117.129  
- Service: HTTP (port 80)  

### Monitoring Stack
- Security Onion → network detection (primary)
- Wazuh → optional log detection
- Nagios → HTTP availability
- Prometheus → system performance

---

## 4. Tool Used: Gobuster

Gobuster is used for:

- directory brute forcing
- endpoint discovery
- web content enumeration

---

## 5. Attack Execution

### Basic Directory Enumeration

```bash id="gobuster-basic"
gobuster dir -u http://192.168.117.129 -w /usr/share/wordlists/dirb/common.txt


Expanded Wordlist
gobuster dir -u http://192.168.117.129 -w /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt
With Extensions
gobuster dir -u http://192.168.117.129 -w /usr/share/wordlists/dirb/common.txt -x php,html,txt
Quiet Mode (Cleaner Output)
gobuster dir -u http://192.168.117.129 -w common.txt -q

## 6. Expected Results

Gobuster will:

send repeated HTTP requests
identify valid directories
return HTTP status codes (200, 301, 403)

## 7. Evidence Generated
### 7.1 Security Onion (PRIMARY)
detects repeated HTTP requests
shows scanning patterns
identifies source IP

### 7.2 Wazuh (OPTIONAL)
may detect:
web server logs
unusual request patterns

### 7.3 Nagios
confirms HTTP service remains UP
shows no service outage

### 7.4 Prometheus
may show:
CPU increase
network traffic spikes

## 8. Screenshots

Store in:

screenshots/

Capture:

Gobuster output
discovered directories
HTTP responses
monitoring dashboards

## 9. GIF Demonstrations

Store in:

gifs/

Recommended:

Gobuster execution
detection in Security Onion
correlation workflow

## 10. Correlation Summary
Tool	Observation
Security Onion	HTTP request burst
Wazuh	possible log entries
Nagios	HTTP still available
Prometheus	performance impact

## 11. Analyst Interpretation

A web enumeration attack is in progress.
The attacker is probing for hidden resources without disrupting service availability.

## 12. Detection Mapping
Technique: Web Resource Discovery
MITRE ATT&CK: T1083 / T1595 (depending on context)

##13. Real-World Relevance

Web enumeration is:

extremely common
often automated
low-noise but high-impact
a precursor to exploitation

## 14. Defensive Measures
Immediate
rate limiting
IP blocking
log analysis
Long-Term
hide sensitive endpoints
use authentication controls
implement WAF (Web Application Firewall)
monitor unusual request patterns

## 15. Interview Talking Point

If asked:

“How did you simulate web attacks?”

Answer:

I used Gobuster to perform directory enumeration against a web service. I observed repeated HTTP requests in Security Onion, validated service availability with Nagios, and checked system impact using Prometheus.

## 16. Key Takeaway

Web enumeration is quiet but powerful.

Detecting it early helps:

prevent exploitation
identify attacker intent
protect application surfaces