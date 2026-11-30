# 01 — Architecture & First Domain Controller

> **Status:** Work in progress · **Covers:** REQ-01.1, REQ-01.3, REQ-01.5

<!--
HOW TO USE THIS TEMPLATE
- Replace every block marked ✏️ WRITE with your own words. Short and specific beats long.
- Replace every 📸 SCREENSHOT line with an image: ![alt text](images/<file-name>.png)
- Delete these HTML comments before the repo goes public.
-->

## 1. Overview

✏️ WRITE (2–3 sentences): What does this lab simulate, and what does this first step build?
*Hint: mention Nile Freight Co., the 5-VM design, and that DC01 is the first domain controller of `ad.nilefreight.com`.*

📸 SCREENSHOT: Architecture diagram (export from the requirements doc) → `images/architecture.png`

## 2. Lab environment

| VM | Role | OS | IP | vCPU / RAM |
| --- | --- | --- | --- | --- |
| DC01 | First DC, FSMO, DNS, DHCP | Windows Server 2025 | 10.10.10.10 | ✏️ |
| DC02 | Replica DC, DNS | Windows Server 2025 | 10.10.10.11 | ✏️ (Task 2) |
| FS01 | File server | Windows Server 2025 | 10.10.10.20 | ✏️ (later) |
| CL01 | Staff workstation | Windows 11 | DHCP | ✏️ (later) |
| ADM01 | Admin workstation | Windows 11 | 10.10.10.30 | ✏️ (later) |

✏️ WRITE: Your host machine specs (CPU, RAM) and hypervisor version.

## 3. Network

✏️ WRITE (1–2 sentences): Why an isolated NAT Network, and why its built-in DHCP is turned off.
*Hint: isolation from your home network; DC01 will be the DHCP server.*

📸 SCREENSHOT: VirtualBox NAT Network settings for `NF-LAN` → `images/t1-nat-network.png`

## 4. Building DC01

### 4.1 Base configuration
✏️ WRITE: The settings you applied (name, static IP, gateway, DNS, time zone) and why a DC needs a static IP.

📸 SCREENSHOT: IPv4 settings of DC01 → `images/t1-dc01-ip.png`

### 4.2 Promoting to a domain controller
✏️ WRITE: The forest/domain name, NetBIOS name and functional level you chose, and one line on why.
*Hint: why a subdomain of a public domain instead of `.local`; why Windows Server 2016 level.*

📸 SCREENSHOT: Promotion wizard — Deployment Configuration page → `images/t1-promote-forest.png`
📸 SCREENSHOT: Promotion wizard — Review Options page → `images/t1-promote-review.png`

### 4.3 Post-promotion configuration

| Setting | Value | Why it matters |
| --- | --- | --- |
| AD Recycle Bin | Enabled | ✏️ |
| Reverse lookup zone | 10.10.10.0/24 | ✏️ |
| DNS forwarder | ✏️ | ✏️ |

📸 SCREENSHOT: ADAC showing Recycle Bin enabled → `images/t1-recycle-bin.png`
📸 SCREENSHOT: DNS Manager with forward + reverse zones → `images/t1-dns-zones.png`

## 5. Validation

| Check | Command | Result |
| --- | --- | --- |
| Domain exists | `Get-ADDomain` | ✏️ |
| Forest level | `(Get-ADForest).ForestMode` | ✏️ |
| Name resolution (internal) | `nslookup ad.nilefreight.com` | ✏️ |
| Name resolution (external) | `nslookup google.com` | ✏️ |
| Recycle Bin | `Get-ADOptionalFeature -Filter *` | ✏️ |

📸 SCREENSHOT: PowerShell window with the validation output → `images/t1-validation.png`

## 6. Problems I hit and how I fixed them

✏️ WRITE: Fill in the cause and the fix for each problem below in your own words. Interviewers love this section.

| Problem | Cause | Fix |
| --- | --- | --- |
| Subnet mask defaulted to 255.0.0.0 | ✏️ | ✏️ |
| DC promoted before being renamed (WIN-xxxx) | ✏️ | ✏️ (netdom computername) |
| DNS server field empty on the DC's NIC | ✏️ | ✏️ |
| nslookup google.com returned google.com.nilefreight.com | ✏️ (DNS suffix devolution + a public domain we don't own) | ✏️ (REQ-05.7) |

## 7. Design decisions

✏️ WRITE: 2–3 bullets: a choice you made and the reason.
*Example: "Chose Desktop Experience over Server Core to speed up learning; Core would be preferred in production because…"*
