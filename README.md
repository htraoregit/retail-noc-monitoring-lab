# Retail NOC Monitoring Lab

## Overview

I built this lab to practice the daily responsibilities of an overnight Network Operations Center (NOC) technician, including infrastructure monitoring, incident response, troubleshooting and shift reporting.

## Tools Used

- Uptime Kuma — infrastructure monitoring and alerting.
- Node.js — runs Uptime Kuma on Windows.
- NGINX — simulated retail web application.
- Gmail SMTP — automated outage and recovery alerts.
- PowerShell — health checks and readiness reporting.

## Monitoring Configuration

| Monitor | Protocol | Purpose |
|---|---|---|
| External Service Availability | HTTPS | External website availability |
| Network Gateway | ICMP | Network connectivity |
| DNS Infrastructure | DNS | Domain name resolution |
| Retail Store Application | HTTP | Application availability |
| Internal Application Port | TCP | Port connectivity |

## Incident Walkthrough

### 1. Outage Detection

I intentionally stopped NGINX to test whether the monitoring system would detect a service outage.

![Outage Dashboard](./screenshots/1-outage-dashboard.png)

### 2. Automated Alerts

The HTTP and TCP monitors detected the outage and sent email notifications.

![HTTP Outage Alert](./02-http-outage-alert.png)

![TCP Outage Alert](./03-tcp-outage-alert.png)

### 3. Troubleshooting

The network and DNS monitors remained operational while the application and TCP checks failed.

![TCP Failure](./04-tcp-failure.png)

![HTTP Failure](./05-http-failure.png)

I checked the running NGINX processes to investigate the service interruption.

![Process Check](./06-nginx-process-check.png)

### 4. Service Recovery

I restarted NGINX and verified that both affected monitors returned to an operational state.

![Recovery Dashboard](./07-recovery-dashboard.png)

### 5. Recovery Notifications

Automated email notifications confirmed that the services were available again.

![HTTP Recovery Alert](./08-http-recovery-alert.png)

![TCP Recovery Alert](./09-tcp-recovery-alert.png)

### 6. Monitoring History

Uptime Kuma recorded the downtime and recovery of both services.

![TCP Recovery](./10-tcp-recovery.png)

![HTTP Recovery](./11-http-recovery.png)

### 7. Operational Readiness

I ran a PowerShell script to verify network connectivity, DNS resolution, TCP connectivity and application availability.

![PowerShell Health Check](./12-health-check.png)

## Run the Health Check

Run the following command from the project directory:

```powershell
powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\health-check.ps1
```

The script saves the results to `shift-report.txt`. The gateway address can be updated if needed.

## Documentation

- [PowerShell Health Check](health-check.ps1)
- [Readiness Report](shift-report.txt)
- [Incident Response Runbook](runbook.md)
- [Shift Handoff Report](shift-handoff.md)

## Lessons Learned

One service outage generated two separate alerts because both the HTTP and TCP monitors detected the failure. In a larger environment, grouping related alerts could reduce duplicate notifications and alert fatigue.

## Future Improvements

- Schedule automated readiness checks before business hours.
- Monitor scheduled backup jobs.
- Group related alerts into a single incident.
- Expand monitoring across multiple locations.

## Scope

This is an independent home lab using a simulated retail application. It is not connected to Mavis Tire or any production infrastructure.
