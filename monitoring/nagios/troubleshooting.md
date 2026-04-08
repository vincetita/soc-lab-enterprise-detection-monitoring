
# Nagios Troubleshooting Guide

## 1. Purpose

This document provides a structured troubleshooting guide for Nagios in the SOC lab.

The goal is to diagnose issues quickly and consistently when:

- Nagios does not start
- host checks fail unexpectedly
- service checks return CRITICAL or UNKNOWN
- the web UI shows incorrect states
- configuration changes do not appear to work

This guide is written to reflect a real operational mindset:

> validate configuration first, isolate the failing layer, then confirm recovery.

---

## 2. Golden Rule

Before restarting Nagios after any configuration change, always validate the configuration.

```bash
sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg