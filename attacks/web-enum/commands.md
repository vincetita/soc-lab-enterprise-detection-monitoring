
# Web Enumeration Commands (Gobuster)

## 1. Purpose

This file documents the exact commands used to simulate web enumeration attacks in the SOC lab.

It ensures:

- reproducibility
- structured demonstrations
- clear documentation
- interview readiness

---

## 2. Basic Directory Enumeration

```bash
gobuster dir -u http://192.168.117.129 -w /usr/share/wordlists/dirb/common.txt


What it does
scans for common directories
identifies accessible endpoints
## 3. Larger Wordlist (Deeper Scan)
gobuster dir -u http://192.168.117.129 -w /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt
What it does
more thorough discovery
higher number of requests

⚠️ Higher load on system

## 4. Add File Extensions
gobuster dir -u http://192.168.117.129 -w common.txt -x php,html,txt
What it does
searches for specific file types
useful for web apps

## 5. Quiet Mode (For Clean Output)

gobuster dir -u http://192.168.117.129 -w common.txt -q

## 6. Control Threads (IMPORTANT)

gobuster dir -u http://192.168.117.129 -w common.txt -t 10
Option	Meaning
-t 10	number of threads

Recommended:

5–15 threads for lab stability

## 7. Output to File
gobuster dir -u http://192.168.117.129 -w common.txt -o gobuster-results.txt

## 8. Filter Status Codes

gobuster dir -u http://192.168.117.129 -w common.txt -s 200,301,403
What it does
shows only relevant responses

## 9. Full Example Command (Recommended)

gobuster dir -u http://192.168.117.129 -w /usr/share/wordlists/dirb/common.txt -t 10 -o results.txt
10. Monitoring During Attack
On Target (Ubuntu)
sudo tail -f /var/log/apache2/access.log
Network Monitoring
sudo tcpdump -i any port 80

## 11. Performance Monitoring

top

or

htop

## 12. Stop the Attack

CTRL + C

## 13. Lab Safety Notes

run only in isolated lab
avoid high thread counts
monitor system load
never scan production systems

## 14. Evidence Collection

Capture:

Gobuster output
discovered directories
access logs
Security Onion alerts
Prometheus metrics

## 5. Interview Talking Point

If asked:

“What tools did you use for web enumeration?”

Answer:

I used Gobuster to enumerate directories and endpoints on a web server. I controlled thread usage to manage load and captured logs and monitoring data to correlate the activity across multiple tools.

## 16. Key Takeaway

Enumeration is not noisy like brute force, but it is highly informative for attackers.

Understanding and detecting it is critical in SOC operations.
