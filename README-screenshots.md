## Incident Walkthrough

I intentionally stopped the NGINX web server to test outage detection, automated alerts, troubleshooting and recovery.

### 1. Outage Detection

The dashboard detected two failed services while the network and DNS remained operational.

![Outage Dashboard](./screenshots/01-outage-dashboard.png)

### 2. Automated Email Alerts

HTTP and TCP failures triggered separate email notifications.

![HTTP Alert](./screenshots/02-http-outage-alert.png)

![TCP Alert](./screenshots/03-tcp-outage-alert.png)

### 3. Troubleshooting

I checked the application port, HTTP availability and running NGINX processes.

![TCP Failure](./screenshots/04-tcp-failure.png)

![HTTP Failure](./screenshots/05-http-failure.png)

![Process Check](./screenshots/06-nginx-process-check.png)

### 4. Service Recovery

After restarting NGINX, the affected monitors returned to an operational state.

![Recovery Dashboard](./screenshots/07-recovery-dashboard.png)

### 5. Recovery Notifications

Automated emails confirmed that both services were available again.

![HTTP Recovery Alert](./screenshots/08-http-recovery-alert.png)

![TCP Recovery Alert](./screenshots/09-tcp-recovery-alert.png)

### 6. Monitoring History

The monitoring graphs recorded the downtime and service recovery.

![TCP Recovery](./screenshots/10-tcp-recovery.png)

![HTTP Recovery](./screenshots/11-http-recovery.png)

### 7. Operational Readiness

I ran a PowerShell script to verify network connectivity, DNS resolution, TCP connectivity and application availability.

![Health Check](./screenshots/12-health-check.png)
