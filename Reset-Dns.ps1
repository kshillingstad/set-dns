# Undoes Set-Dns.ps1: returns every physical network adapter to
# automatic (DHCP-assigned) DNS and flushes the DNS cache. Must run elevated.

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
            Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ResetServerAddresses -ErrorAction Stop
            Write-Host "[OK]    $($a.Name) ($($a.Status)) -> automatic" -ForegroundColor Green
        } catch {
            Write-Host "[Error] $($a.Name): $($_.Exception.Message)" -ForegroundColor Red
        }
    }

    Clear-DnsClientCache -ErrorAction SilentlyContinue
}

Write-Host ''
Read-Host 'Press Enter to close' | Out-Null
