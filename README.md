# Retail NOC Monitoring Lab

I built this small lab to practice the work involved in an overnight Network Operations Center (NOC). The goal was to detect a service outage, figure out what went wrong, restore the service, and report its status before the next shift.

## Tools used

- Uptime Kuma: monitors services and sends alerts.
- Node.js: runs Uptime Kuma on Windows.
- NGINX: acts as a test retail web application.
- Gmail SMTP: delivers outage and recovery notifications.
- PowerShell: runs health checks and creates a readiness report.

## What I monitored

| Monitor | Check | Purpose |
| --- | --- | --- |
| External Service Availability | HTTPS | Checks whether an external website responds. |
| Network Gateway | ICMP (ping) | Checks whether the local router is reachable. |
| DNS Infrastructure | DNS | Checks whether a public DNS server can resolve a domain. |
| Retail Store Application | HTTP | Checks whether the test web application responds. |
| Internal Application Port | TCP port 80 | Checks whether the web server port is reachable. |

## Outage test

I intentionally stopped NGINX to test the monitoring setup. Uptime Kuma detected both HTTP and TCP failures and sent two email alerts. The gateway, DNS and external website checks stayed healthy.

I restarted NGINX and ran the PowerShell health check to confirm that the web application returned HTTP 200 and port 80 was reachable again.

One improvement I would make is grouping related alerts into a single incident. In this test, two alerts were caused by the same service interruption.

## Run the readiness check

From Command Prompt, open this project folder and run:

```cmd
powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\health-check.ps1
```

The script checks the local gateway, DNS, TCP port 80 and the retail web application. It saves the results to `shift-report.txt`. The gateway address can be changed in the script if needed.

## Project files

- `health-check.ps1` - PowerShell health checks.
- `shift-report.txt` - Results from the lab's successful readiness check.
- `runbook.md` - Steps for handling common outages.
- `shift-handoff.md` - Summary of the test incident and recovery.
- `screenshots/` - Evidence from the lab.

## Scope

This is an independent home lab. The retail application is simulated and runs on one Windows computer. It is not connected to Mavis Tire or any production systems. The readiness script is run on demand; it is not scheduled yet.
