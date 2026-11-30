# 01 — Architecture & First Domain Controller

> **Status:** ✅ Done · **Covers:** REQ-01.1, REQ-01.3, REQ-01.4

## 1. Overview

This lab simulates the Active Directory identity platform of Nile Freight Co., a fictional logistics company with 250 employees and offices in Cairo and Alexandria. In this first step, I built the first domain controller (DC01), created the `ad.nilefreight.com` forest with integrated DNS, and enabled the AD Recycle Bin.

## 2. Lab environment

| VM | Role | OS | IP | RAM |
| --- | --- | --- | --- | --- |
| DC01 | First DC, FSMO, DNS | Windows Server 2025 | 10.10.10.10 | 3 GB |
| DC02 | Second DC, DNS | Windows Server 2025 | 10.10.10.11 | Task 2 |
| FS01 | File server | Windows Server 2025 | 10.10.10.20 | later |
| CL01 | Staff workstation | Windows 11 | 10.10.10.100 | later |

Host: AMD Ryzen 5 3600 (6 cores / 12 threads), 32 GB RAM, Oracle VirtualBox.

## 3. Network

The lab runs on an isolated VirtualBox NAT Network so that its domain controllers and DNS never interfere with my home network, while the VMs still reach the internet for updates. The NAT Network's built-in DHCP is turned off because every VM has a static IP at this scale, and a second DHCP server on the same network would only cause conflicts.

![NF-LAN NAT Network settings](images/t1-nat-network.png)

## 4. Building DC01

### 4.1 Base configuration

Before promotion, DC01 was renamed, given a static IP (10.10.10.10/24, gateway 10.10.10.1) and set to the Cairo time zone. A domain controller needs a static IP because it is the domain's DNS server: every domain member is configured to query that address, and the DNS records clients use to find the DC point to it. If the IP changed, clients would lose both DNS and logons.

### 4.2 Promoting to a domain controller

The forest is named `ad.nilefreight.com`, a subdomain of the company's public domain, following Microsoft's guidance. A `.local` name conflicts with multicast DNS and is not routable, which blocks public certificates and syncing to Entra ID later. Using a subdomain instead of `nilefreight.com` itself keeps internal AD DNS separate from the public website. In this lab the parent domain is not actually owned, which caused the DNS devolution issue in section 6.

![DC01 joined to ad.nilefreight.com](images/t1-dc01-domain.png)

### 4.3 Post-promotion configuration

| Setting | Value | Why it matters |
| --- | --- | --- |
| AD Recycle Bin | Enabled | Deleted objects can be restored with all attributes and group memberships within 180 days. Without it, a deleted user becomes a tombstone stripped of most attributes, and full recovery needs an authoritative restore from backup. |
| Reverse lookup zone | 10.10.10.0/24 | Maps IP addresses back to hostnames, so an IP seen in logs or audits can be traced to a machine. |
| DNS forwarder | 10.10.10.1 | The upstream DNS server DC01 sends queries it cannot answer itself, such as internet names (currently VirtualBox's NAT DNS). |

![Recycle Bin enabled in ADAC](images/t1-recycle-bin.png)

![Forward and reverse DNS zones with DC01's PTR record](images/t1-dns-zones.png)

## 5. Validation

```powershell
hostname; Get-ADDomain | Select DNSRoot,NetBIOSName; (Get-ADForest).ForestMode; nslookup ad.nilefreight.com; nslookup 10.10.10.10; nslookup google.com.
```

```text
DC01

Server:  localhost.localdomain
Address:  ::1

Non-authoritative answer:
Name:    ad.nilefreight.com.nilefreight.com
Addresses:  2600:1f18:4ae:c606:78d4:4260:db4e:aeee
          2600:1f18:4ae:c605:dd5d:b838:5816:d7fb
          54.243.117.197
          13.223.25.84

Server:  localhost.localdomain
Address:  ::1

Name:    DC01.ad.nilefreight.com
Address:  10.10.10.10

Server:  localhost.localdomain
Address:  ::1

Non-authoritative answer:
Name:    google.com
Addresses:  2a00:1450:4006:811::200e
          142.251.36.142

DNSRoot            NetBIOSName
-------            -----------
ad.nilefreight.com NILEFREIGHT
Windows2016Forest
```

Hostname, domain, forest level, reverse lookup and internet resolution are all correct. The first `nslookup` shows the devolution issue from section 6: without a trailing dot, the query was rewritten to `ad.nilefreight.com.nilefreight.com` and answered by a third party.

## 6. Problems I hit and how I fixed them

| Problem | Cause | Fix |
| --- | --- | --- |
| DC promoted before being renamed (`WIN-xxxx`) | A DC's name is registered in AD, DNS and Kerberos SPNs, so a normal rename can break authentication and replication. | Renamed safely with `netdom computername`: added DC01 as an alternate name, made it primary, rebooted, then removed the old name. |
| `nslookup google.com` returned `google.com.nilefreight.com` with third-party IPs | DNS suffix devolution: Windows appended the parent suffix `nilefreight.com` to the query. That domain is publicly registered by someone else and answers any name with a wildcard, so lookups leaked to a third party. | Disable devolution by GPO (REQ-05.5) so queries never climb above `ad.nilefreight.com`. In production, the AD namespace must sit under a domain the company owns. |

## 7. Design decisions

- **Desktop Experience instead of Server Core:** chosen to make learning and troubleshooting easier. In production, Server Core is preferred for DCs: no GUI means a smaller attack surface, fewer patches and lower resource use.
- **Functional level Windows Server 2016 on Windows Server 2025:** the functional level sets the oldest Windows Server version allowed as a DC. 2016 still allows DCs from 2016 to 2025 while providing every feature this project needs.
