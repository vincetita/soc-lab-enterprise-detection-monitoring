# Reconnaissance Commands (Nmap)

## 1. Purpose

This file documents the exact Nmap commands used to simulate reconnaissance activity in the SOC lab.

It supports:

- reproducibility
- structured demonstrations
- portfolio transparency
- interview explanation

---

## 2. Basic Scan

```bash
nmap 192.168.117.129


What it does
scans top 1000 ports
identifies open/closed ports

## 3. Service Version Detection

nmap -sV 192.168.117.129

What it does
identifies running services
detects version information

## 4. OS Detection + Aggressive Scan

nmap -A 192.168.117.129

Includes
OS detection
service detection
traceroute
scripts

⚠️ Use carefully (higher load)

## 5. Full Port Scan

nmap -p- 192.168.117.129
What it does
scans all 65535 ports
finds non-standard services

## 6. Stealth SYN Scan

nmap -sS 192.168.117.129

What it does
half-open scan
less noisy than full TCP connect

## 7. Fast Scan (Low Impact)

nmap -F 192.168.117.129
What it does
scans fewer ports
faster, lighter

## 8. Timing Control (Important for Lab Stability)

nmap -T3 192.168.117.129

Option	Meaning
-T3	balanced speed
-T4	faster, more aggressive
-T5	very aggressive (avoid in small lab)

## 9. Output Logging

Save scan results:

nmap -sV 192.168.117.129 -oN nmap-output.txt

Other formats:

nmap -sV 192.168.117.129 -oA scan_results

Creates:

.nmap
.xml
.gnmap

## 10. Scan Multiple Targets
nmap 192.168.117.0/24

## 11. Detect Specific Ports

nmap -p 22,80,443 192.168.117.129

## 12. Network Observation (Optional)

From monitoring system:

sudo tcpdump -i any port 22 or port 80

## 13. Verification on Target

Check listening services:

ss -tulpn

## 14. Stopping the Scan

Press:

CTRL + C

## 15. Lab Safety Notes

run only inside isolated lab
avoid -T5 in small environments
monitor CPU usage
do not scan external systems

## 16. Evidence Collection

Capture:

Nmap output
detected open ports
Security Onion alerts
Prometheus metrics (if affected)

## 17. Interview Talking Point

If asked:

“What recon commands did you use?”

Answer:

I used Nmap for reconnaissance, including service detection (-sV), full port scans (-p-), and controlled timing (-T3) to balance performance and realism. I logged outputs and correlated them with network and monitoring tools.

18. Key Takeaway

The command is simple — the value is in what you observe and how you interpret it.
