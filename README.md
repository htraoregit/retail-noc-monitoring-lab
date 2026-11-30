# Retail NOC Monitoring Lab

## Overview

I built a small NOC lab to get hands-on experience with infrastructure monitoring, outage detection, troubleshooting, and shift reporting in a retail environment.

## Tools Used

- Uptime Kuma - Monitoring and alerting
- Node.js - Application runtime
- NGINX - Test web server
- Gmail SMTP - Email notifications
- PowerShell - Health checks and reporting

## Monitoring Setup

| Monitor | Protocol | Purpose |
|---|---|---|
| External Website | HTTPS | Website availability |
| Network Gateway | ICMP | Network connectivity |
| DNS Infrastructure | DNS | Name resolution |
| Retail Application | HTTP | Application availability |
| Internal Application Port | TCP | Port connectivity |

## Incident Simulation

I intentionally stopped the NGINX server to simulate an application outage. Uptime Kuma detected the HTTP and TCP failures and sent email alerts while the network and DNS checks remained healthy.

I checked the running processes, restarted NGINX, and verified that both services recovered.

## PowerShell Health Check

The script checks network connectivity, DNS resolution, TCP port availability, and HTTP response status. It also generates a readiness report for shift handoff.

Run from the project folder:

```powershell
powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\health-check.ps1
```

## Project Files

- [Health Check Script](health-check.ps1)
- [Readiness Report](shift-report.txt)
- [Incident Response Runbook](runbook.md)
- [Shift Handoff Report](shift-handoff.md)

## Lessons Learned

A single application outage triggered two separate alerts. Grouping related alerts could help reduce duplicate notifications and alert fatigue.

## Future Improvements

- Schedule daily readiness checks.
- Monitor backup jobs.
- Group related incident alerts.
- Expand monitoring to multiple locations.

## Scope

This is an independent home lab running on Windows, not a production environment.
