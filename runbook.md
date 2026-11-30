# NOC Incident Response Runbook

Use this guide when a monitoring alert comes in.

## First steps

1. Acknowledge the alert and record the time.
2. Check which services are affected and determine the impact.
3. Review the monitoring dashboard and run the appropriate checks below.

| Issue | What to check | Who to contact if unresolved |
| --- | --- | --- |
| Network connectivity | Ping the gateway and check connectivity. | Network Operations |
| DNS failure | Run nslookup and verify the DNS resolver. | Network Operations |
| Application outage | Check the HTTP response, TCP port, service status and logs. | Application Support |

## Application outage example

Run these commands in Command Prompt for the local lab:

```cmd
ping 192.168.1.1
nslookup google.com 8.8.8.8
netstat -ano -p tcp | findstr :80
tasklist /fi "imagename eq nginx.exe"
```

Look for a listening entry on local port 80 and check whether NGINX is running. If the service is stopped, restart it only when authorized. In this lab, run `start nginx.exe` from the NGINX folder.

## Before closing an incident

- Verify that the affected monitors are healthy again.
- Record the cause, actions taken and recovery time.
- Escalate unresolved issues to the appropriate on-call team and include them in the next shift's handoff.

For a critical outage, follow the company's escalation policy immediately. This runbook is a lab example, not an approved production procedure.
