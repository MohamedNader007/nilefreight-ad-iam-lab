# Nile Freight Co. — Active Directory Identity Foundation

> 🚧 **Work in progress.** Built task by task over 4 weeks; see the progress table below.

An Active Directory identity platform for **Nile Freight Co.**, a fictional 250-person logistics company with offices in Cairo and Alexandria. The lab is built like a real client engagement: every requirement has an ID, every deliverable has acceptance tests, and every step is documented.

## What it covers

- Two domain controllers, DNS and DHCP for `ad.nilefreight.com`
- OU design and naming standards
- Joiner-Mover-Leaver automation in PowerShell from an HR feed
- Role-based access to file shares (AGDLP)
- Group Policy baselines
- Tiered admin model, Windows LAPS, gMSA and Protected Users
- Delegated administration for Helpdesk, HR and Desktop teams
- Auditing, access-review and hygiene reports
- Security validation with PingCastle and BloodHound, before and after

## Lab environment

| VM | Role | OS | IP |
| --- | --- | --- | --- |
| DC01 | First DC, FSMO, DNS, DHCP | Windows Server 2025 | 10.10.10.10 |
| DC02 | Replica DC, DNS | Windows Server 2025 | 10.10.10.11 |
| FS01 | File server | Windows Server 2025 | 10.10.10.20 |
| CL01 | Staff workstation | Windows 11 | DHCP |
| ADM01 | Admin workstation | Windows 11 | 10.10.10.30 |

## Progress

| # | Task | Status | Docs |
| --- | --- | --- | --- |
| 1 | First domain controller (DC01) and forest | ✅ Done | [01-architecture](docs/01-architecture.md) |
| 2 | Second domain controller (DC02) and replication | ⏳ Next | |

## Repository layout

| Folder | Contents |
| --- | --- |
| `docs/` | Design and build documentation, one file per area |
| `docs/images/` | Evidence screenshots |
| `build/` | PowerShell scripts that build the lab |
| `runbooks/` | Troubleshooting and operations guides |
