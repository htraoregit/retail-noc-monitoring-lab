# Overnight NOC - Shift Handoff

**Environment:** Retail NOC home lab  
**Test date:** November 29, 2026  
**Shift covered:** Simulated 11 PM-7 AM shift

## Incidents

**INC-001 - Retail application outage (planned lab test)**

The NGINX web server was intentionally stopped. Uptime Kuma detected HTTP and TCP failures and sent two email alerts. The gateway, DNS and external website remained available.

## Resolved

NGINX was restarted. At 9:23 PM, the PowerShell readiness check confirmed that the gateway was reachable, DNS was working, TCP port 80 was accessible and the web server returned HTTP 200.

## Unresolved

No issues were found by the final readiness check.

## Notes for the next shift

Continue monitoring the application. Consider grouping HTTP and TCP alerts when they are caused by the same outage to reduce duplicate notifications.
