# set-dns

Sets Windows IPv4 DNS to Cloudflare (1.1.1.1) primary and Google (8.8.8.8) secondary on every physical network adapter, then flushes the DNS cache.

## Set DNS

1. Right-click the Start button and choose **Terminal (Admin)** or **Windows PowerShell (Admin)**, then choose **Yes**.
2. Type this and press Enter:

```
irm https://kshillingstad.github.io/set-dns | iex
```

The short address serves `index.html`, which is the script itself.

## No-download alternative

Same result, typed into the same Administrator window, with nothing fetched from the internet:

```
Get-NetAdapter -Physical | Set-DnsClientServerAddress -ServerAddresses 1.1.1.1,8.8.8.8
```

## Undo (back to automatic DNS)

In an Administrator window:

```
Get-NetAdapter -Physical | Set-DnsClientServerAddress -ResetServerAddresses
```
