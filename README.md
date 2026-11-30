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

## Incident Walkthrough

### Outage Detection

I stopped NGINX to simulate an application outage.

![Outage](screenshots/01-outage-dashboard.png)

### Email Alert

Uptime Kuma detected the failure and sent an email.

![Alert](screenshots/02-http-outage-alert.png)

### Service Recovery

I restarted NGINX and verified that the services recovered.

![Recovery](screenshots/07-recovery-dashboard.png)

![Recovery Alert](screenshots/08-http-recovery-alert.png)

### Health Check

I ran a PowerShell script to verify service availability.

![Health Check](screenshots/12-health-check.png)

[View all screenshots](screenshots/)
## PowerShell Health Check

The script checks network connectivity, DNS resolution, TCP port availability, and HTTP response status. It also generates a readiness report for shift handoff.

Run from the project folder:

```powershell
powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\health-check.ps1
```

## Project Files

- [Health Check Script](health-check.ps1)
- [Readiness Report](reports/shift-report.txt)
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

