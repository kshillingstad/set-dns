# Sets IPv4 DNS on every physical network adapter to
# Cloudflare (1.1.1.1) primary and Google (8.8.8.8) secondary,
# then flushes the DNS cache. Must run elevated.

$dns = '1.1.1.1', '8.8.8.8'

$identity  = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object Security.Principal.WindowsPrincipal($identity)
$isAdmin   = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host '[Error] This must run as Administrator. Nothing was changed.' -ForegroundColor Red
} else {
    $adapters = @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue)
    if ($adapters.Count -eq 0) {
        Write-Host '[Error] No physical network adapters found. Nothing was changed.' -ForegroundColor Red
    }

    foreach ($a in $adapters) {
        try {
            Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ServerAddresses $dns -ErrorAction Stop
            Write-Host "[OK]    $($a.Name) ($($a.Status)) -> $($dns -join ', ')" -ForegroundColor Green
        } catch {
            Write-Host "[Error] $($a.Name): $($_.Exception.Message)" -ForegroundColor Red
        }
    }

    Clear-DnsClientCache -ErrorAction SilentlyContinue

    if ($adapters.Count -gt 0) {
        try {
            Resolve-DnsName -Name 'example.com' -Type A -DnsOnly -ErrorAction Stop | Out-Null
            Write-Host '[OK]    DNS lookup test passed.' -ForegroundColor Green
        } catch {
            Write-Host "[Warn]  DNS lookup test failed: $($_.Exception.Message)" -ForegroundColor Yellow
        }
    }
}

Write-Host ''
Read-Host 'Press Enter to close' | Out-Null
