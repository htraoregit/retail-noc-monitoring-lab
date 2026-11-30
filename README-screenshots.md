## Incident walkthrough

This was a controlled outage of a local NGINX test service, not a production incident. The screenshots show how monitoring, alerts and recovery worked.

### Outage dashboard

Two local application checks failed while the other monitors remained available.

![Outage dashboard](screenshots/01-outage-dashboard.png)

### HTTP outage alert

The email reported a refused connection to the local web server.

![HTTP outage alert](screenshots/02-http-outage-alert.png)

### TCP outage alert

The email reported that the application port was unavailable.

![TCP outage alert](screenshots/03-tcp-outage-alert.png)

### TCP connectivity failure

The TCP monitor recorded the failed checks and downtime.

![TCP connectivity failure](screenshots/04-tcp-failure.png)

### HTTP application failure

The HTTP monitor recorded the web application outage.

![HTTP application failure](screenshots/05-http-failure.png)

### NGINX process check

I stopped the local test service and confirmed that no NGINX processes remained.

![NGINX process check](screenshots/06-nginx-process-check.png)

### Service recovery

All monitors returned to an operational state after the local service was restarted.

![Service recovery](screenshots/07-recovery-dashboard.png)

### HTTP recovery alert

The web application returned HTTP 200 OK.

![HTTP recovery alert](screenshots/08-http-recovery-alert.png)

### TCP recovery alert

The TCP connection to the application port succeeded again.

![TCP recovery alert](screenshots/09-tcp-recovery-alert.png)

### TCP recovery history

The TCP monitor shows successful checks after the outage.

![TCP recovery history](screenshots/10-tcp-recovery.png)

### HTTP recovery history

The HTTP monitor shows the outage and recovery in its event history.

![HTTP recovery history](screenshots/11-http-recovery.png)

### PowerShell readiness report

The gateway, DNS, TCP and HTTP checks all passed.

![PowerShell readiness report](screenshots/12-health-check.png)
