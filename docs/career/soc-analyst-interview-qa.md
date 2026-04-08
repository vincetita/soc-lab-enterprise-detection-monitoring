# SOC Analyst Interview Q&A

This file contains concise, interview-ready questions and answers based on the lab.

## Q1. How would you explain the purpose of this lab in one minute?

This lab demonstrates how attacker activity can be generated, detected, correlated, and communicated across multiple tools. I used Nagios for uptime monitoring, Prometheus for metrics, Wazuh for host detections, Security Onion for network visibility, and Kali for attack simulation. The goal was not just to trigger alerts, but to build a coherent investigation story.

## Q2. Why did you include both Nagios and Prometheus?

They solve related but different problems. Nagios is strong for host and service state monitoring, while Prometheus is stronger for time-series metrics, trend analysis, and threshold-based alerting. Using both shows a more mature observability approach.

## Q3. What is the value of Wazuh in the lab?

Wazuh gives me host-based visibility into Linux and Windows events. It helps transform raw logs into security-relevant alerts and is central to showing how repeated authentication failures or suspicious host activity can be detected and investigated.

## Q4. What does Security Onion add?

Security Onion adds network context. It helps validate that an event seen in logs also had corresponding traffic on the wire. That makes investigations stronger because I can compare host evidence and network evidence rather than relying on only one source.

## Q5. How do you present brute-force detection clearly?

I walk through it as a timeline:
1. Kali sends repeated SSH login attempts.
2. Ubuntu records failed authentication events.
3. Wazuh generates related alerts.
4. Security Onion shows SSH traffic.
5. Nagios confirms service reachability.
6. Prometheus adds performance context.

## Q6. Why is correlation important?

Because single tools always have blind spots. Correlation reduces uncertainty. If multiple tools support the same conclusion, confidence in the incident story is much higher.

## Q7. How would you triage a suspicious alert?

I would confirm the source and destination, identify the affected host, review whether the activity is expected, examine logs and related alerts, look for corroborating network evidence, and then decide whether the event is benign, suspicious, or a confirmed incident.

## Q8. Which MITRE ATT&CK techniques does your lab demonstrate?

The clearest examples are:
- T1110 Brute Force
- T1595 Active Scanning
- T1595.003 Wordlist Scanning

## Q9. What was one important lesson from building the lab?

Good documentation matters almost as much as implementation. A working alert is useful, but being able to explain why it matters, how it was validated, and how the tools relate is what makes the project interview-ready.

## Q10. How would you improve this lab further?

I would add richer case management, more detections, additional Windows-focused attack scenarios, and tighter automation around evidence collection and dashboard snapshotting.
