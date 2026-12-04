# 02 — Second Domain Controller & Replication

> **Status:** ✅ Done · **Covers:** REQ-01.2

## 1. Why a second DC

A second domain controller gives Nile Freight high availability: if one DC goes down, the other keeps authentication, DNS and Group Policy running, and the two share the logon load. In this lab both DCs sit in the same AD site; in production, DC02 would serve Alexandria from its own site so users there authenticate locally instead of across the WAN.

## 2. DC02 build

| Setting | Value |
| --- | --- |
| Name | DC02 |
| OS | Windows Server 2025 (Desktop Experience), fresh install from ISO |
| IP | 10.10.10.11/24, gateway 10.10.10.1 |
| Time zone | Cairo |
| Role | Additional DC in `ad.nilefreight.com`, with DNS and Global Catalog |
| Replicated from | DC01 |

## 3. DNS client settings

Each DC points to its partner first, so replication can always find the other DC, and to itself second, so DNS keeps working if the partner is down.

| DC | Preferred DNS | Alternate DNS |
| --- | --- | --- |
| DC01 | 10.10.10.11 | 10.10.10.10 |
| DC02 | 10.10.10.10 | 10.10.10.11 |

Before promotion, DC02 pointed only to DC01, because the wizard must find the domain's DNS records on an existing DC.

## 4. FSMO roles

All five FSMO roles (operations that only one DC may perform, such as the PDC emulator and RID master) remain on DC01. If DC01 fails, logons and DNS continue on DC02, but role-specific operations stop over time. If DC01 is coming back, wait or transfer the roles; if it is lost for good, seize them on DC02 and never reconnect DC01.

```text
Schema master               DC01.ad.nilefreight.com
Domain naming master        DC01.ad.nilefreight.com
PDC                         DC01.ad.nilefreight.com
RID pool manager            DC01.ad.nilefreight.com
Infrastructure master       DC01.ad.nilefreight.com
```

## 5. Validation

Created a test user on DC01 and confirmed it appeared on DC02, then did the same in reverse. `repadmin /replsummary` reports 0 failures in both directions, and DC02 shares SYSVOL and NETLOGON.

```text
Name IPv4Address IsGlobalCatalog
---- ----------- ---------------
DC01 10.10.10.10            True
DC02 10.10.10.11            True

Source DSA          largest delta    fails/total %%   error
 DC01                      56m:10s    0 /   5    0
 DC02                      03m:59s    0 /   5    0

Destination DSA     largest delta    fails/total %%   error
 DC01                      04m:03s    0 /   5    0
 DC02                      56m:10s    0 /   5    0
```

![DC01 and DC02 in the Domain Controllers OU](images/t2-domain-controllers.png)

## 6. Problems I hit and how I fixed them

| Problem | Cause | Fix |
| --- | --- | --- |
| DC02 could not contact DC01: ping, DNS and LDAP all timed out | Both DCs were cloned from a template that was never generalized with sysprep, so they shared the same MAC address and machine SID. The duplicate MAC broke all traffic between them. | Sysprep on the clone failed (rearm limit reached, `0xc004d307`), so DC02 was rebuilt from the ISO. Lesson: always generalize a template with `sysprep /generalize` before cloning. |
| Promotion wizard rejected `NILEFREIGHT\Administrator` but accepted `Administrator@ad.nilefreight.com` | A machine outside the domain cannot easily resolve the short NetBIOS name; the UPN carries the full DNS domain name, which DC01's DNS resolves. | Used the UPN form for the promotion. |
| `dcdiag` failed `DFSREvent` and `SystemLog` on DC02 | DC02 was powered off instead of shut down. DFSR logged event 2212 and recovered its database on its own (2214). | No action needed; the tests clear once the events are older than 24 hours. Lesson: always shut DCs down cleanly. |
