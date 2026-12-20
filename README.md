# Nile Freight Co. — Active Directory Identity Foundation

An Active Directory identity platform for **Nile Freight Co.**, a fictional 250-person logistics company with offices in Cairo and Alexandria. It focuses on the everyday work of an IAM engineer: getting people the right access when they join, changing it when they move, removing it when they leave, and proving who has access to what.

## Highlights

- **250 users** created from an HR feed by a PowerShell Joiner script, then moved and offboarded by Mover and Leaver scripts
- **13 role groups** and **12 resource groups** for file shares, following AGDLP
- **4 GPOs:** password and lockout policy, workstation screen lock, mapped drive, Windows LAPS
- **Least privilege:** separate admin account in Protected Users, LAPS on workstations, and a Helpdesk that can reset passwords and read LAPS without being Domain Admin
- **Access report** with 5 checks: it caught 2 issues I planted to test it (an orphan account and a password that never expires), plus an unmanaged local admin I found myself. All 3 were fixed and verified with a second run
- **5 troubleshooting runbooks** based on problems I hit while building it

## How it fits together

```mermaid
flowchart LR
    HR[HR feed CSV] --> JML[Joiner / Mover / Leaver scripts]
    JML --> U[Users in Staff OU]
    U --> GG[Role groups GG_*]
    GG --> DL[Resource groups DL_FS01_*]
    DL --> FS[FS01 file shares]
    GPO[GPOs] --> CL[CL01 workstation]
    HD[Helpdesk GG_IT_Helpdesk] --> D1[Reset and unlock on Staff]
    HD --> D2[Read LAPS on Workstations]
    REP[Access report] -.audits.-> U
```

## Lab environment

| VM | Role | OS | IP |
| --- | --- | --- | --- |
| DC01 | First DC, FSMO, DNS | Windows Server 2025 | 10.10.10.10 |
| DC02 | Second DC, DNS | Windows Server 2025 | 10.10.10.11 |
| FS01 | File server | Windows Server 2025 | 10.10.10.20 |
| CL01 | Staff workstation | Windows 11 | 10.10.10.100 |

## Progress

| # | Task | Status | Docs |
| --- | --- | --- | --- |
| 1 | First domain controller (DC01) and forest | ✅ Done | [01-architecture](docs/01-architecture.md) |
| 2 | Second domain controller (DC02) and replication | ✅ Done | [02-second-dc](docs/02-second-dc.md) |
| 3 | Join FS01 and CL01 to the domain | ✅ Done | [03-member-servers](docs/03-member-servers.md) |
| 4 | OU structure (PowerShell) | ✅ Done | [04-ou-structure](docs/04-ou-structure.md) |
| 5 | HR feed and role matrix | ✅ Done | [05-hr-feed-role-matrix](docs/05-hr-feed-role-matrix.md) |
| 6 | Joiner automation (PowerShell) | ✅ Done | [06-joiner](docs/06-joiner.md) |
| 7 | Mover automation (PowerShell) | ✅ Done | [07-mover](docs/07-mover.md) |
| 8 | Leaver automation (PowerShell) | ✅ Done | [08-leaver](docs/08-leaver.md) |
| 9 | File shares with AGDLP | ✅ Done | [09-file-shares](docs/09-file-shares.md) |
| 10 | Group Policy baseline | ✅ Done | [10-group-policy](docs/10-group-policy.md) |
| 11 | Admin accounts, Protected Users and LAPS | ✅ Done | [11-admin-laps](docs/11-admin-laps.md) |
| 12 | Helpdesk delegation (password resets, unlocks) | ✅ Done | [12-helpdesk-delegation](docs/12-helpdesk-delegation.md) |
| 13 | Access and hygiene reports (PowerShell) | ✅ Done | [13-access-reports](docs/13-access-reports.md) |
| 14 | Troubleshooting runbooks | ✅ Done | [runbooks](runbooks/README.md) |
| 15 | Final review | ✅ Done | This README |

## What I learned

The hardest part for me was writing PowerShell. I was new to it, so I wrote the Joiner, Mover, Leaver and report scripts step by step, running them with -WhatIf first and fixing one error at a time. By the end I understood why each line is there, not just what it does.

## Next

A Microsoft Entra ID project built on the same company, and the SC-300 exam.

## Repository layout

| Folder | Contents |
| --- | --- |
| `docs/` | One doc per task, with screenshots in `docs/images/` |
| `build/` | PowerShell scripts that build the lab |
| `data/` | Fictional HR feed and role matrix used by the lifecycle scripts |
| `lifecycle/` | Joiner, Mover and Leaver scripts |
| `reports/` | Access and hygiene report script |
| `runbooks/` | Troubleshooting runbooks for common helpdesk and IAM tickets |
