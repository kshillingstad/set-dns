# set-dns

Sets Windows IPv4 DNS to Cloudflare (1.1.1.1) primary and Google (8.8.8.8) secondary on every physical network adapter, then flushes the DNS cache.

## Set DNS

Paste into Command Prompt (or Win+R). Approve the Administrator prompt that appears.

```
powershell -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command [Net.ServicePointManager]::SecurityProtocol=3072; irm https://raw.githubusercontent.com/kshillingstad/set-dns/bc10075f09acf7c2b90f0fb8ead5bdd8cadfbe7c/Set-Dns.ps1 | iex'"
```

## Undo (back to automatic DNS)

```
powershell -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command [Net.ServicePointManager]::SecurityProtocol=3072; irm https://raw.githubusercontent.com/kshillingstad/set-dns/bc10075f09acf7c2b90f0fb8ead5bdd8cadfbe7c/Reset-Dns.ps1 | iex'"
```

The URLs are pinned to a commit, so the script that runs cannot change without the command changing.
