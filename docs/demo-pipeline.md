# Live Demo Recording Pipeline

This document explains how to record terminal, dashboard, and browser demos and convert them into recruiter-friendly GIFs and videos.

## Why use both video and GIF

- **Video** is best for full walkthroughs and smoother playback
- **GIF** is best for quick previews directly inside GitHub Pages and README files

## Recommended workflow

### 1. Record the action
Use one of the following:
- OBS Studio for full-screen or window recording
- ShareX for shorter screen captures on Windows
- `asciinema` for terminal-first Linux demos

### 2. Trim the recording
Trim dead time so the first few seconds already show motion or value.

### 3. Export to MP4
Keep a high-quality MP4 master.

### 4. Convert a short segment to GIF
Use `ffmpeg` plus palette generation for cleaner output.

## Suggested demo types

- Hydra brute force terminal sequence
- Wazuh alert drill-down
- Prometheus targets and graph review
- Nagios service state change walkthrough
- Security Onion hunt timeline

## Naming convention

- `hydra-ssh-bruteforce.mp4`
- `hydra-ssh-bruteforce.gif`
- `wazuh-alert-drilldown.mp4`
- `wazuh-alert-drilldown.gif`

## Website usage

- Use GIFs for inline previews
- Link to MP4 for higher-quality full-view playback
