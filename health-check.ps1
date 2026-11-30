
$checks = @(
    "RETAIL NOC - SHIFT READINESS REPORT"
    "Generated: $(Get-Date)"
    "--------------------------------"
    "Gateway: $(Test-Connection 192.168.1.1 -Count 1 -Quiet)"
    "DNS: $(try { Resolve-DnsName google.com -Server 8.8.8.8 -ErrorAction Stop | Out-Null; 'UP' } catch { 'DOWN' })"
    "TCP Port 80: $(Test-NetConnection 127.0.0.1 -Port 80 -InformationLevel Quiet)"
    "Retail Application: $(try { (Invoke-WebRequest http://127.0.0.1 -UseBasicParsing -TimeoutSec 5 -ErrorAction Stop).StatusCode } catch { 'DOWN' })"
)

New-Item -ItemType Directory -Force "$PSScriptRoot\reports" | Out-Null
$checks | Tee-Object -FilePath "$PSScriptRoot\reports\shift-report.txt"

