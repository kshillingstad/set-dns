# set-dns

Sets Windows IPv4 DNS to Cloudflare (1.1.1.1) primary and Google (8.8.8.8) secondary on every physical network adapter, then flushes the DNS cache.

## Set DNS

Type into Command Prompt (or Win+R), then approve the Administrator prompt that appears.

```
powershell "irm https://kshillingstad.github.io/set-dns | iex"
```

The short address serves `index.html`, a small launcher that opens an elevated PowerShell window and runs `Set-Dns.ps1` pinned to a commit.

## Undo (back to automatic DNS)

```
powershell -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command [Net.ServicePointManager]::SecurityProtocol=3072; irm https://raw.githubusercontent.com/kshillingstad/set-dns/bc10075f09acf7c2b90f0fb8ead5bdd8cadfbe7c/Reset-Dns.ps1 | iex'"
```

## Fully pinned alternative

Same result as the short command, without going through the launcher:

```
powershell -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command [Net.ServicePointManager]::SecurityProtocol=3072; irm https://raw.githubusercontent.com/kshillingstad/set-dns/bc10075f09acf7c2b90f0fb8ead5bdd8cadfbe7c/Set-Dns.ps1 | iex'"
```
