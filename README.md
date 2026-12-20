# Nile Freight Co. — Active Directory Identity Foundation

> 🚧 **Work in progress.** Built task by task; see the progress table below.

An Active Directory identity platform for **Nile Freight Co.**, a fictional 250-person logistics company with offices in Cairo and Alexandria. It focuses on the everyday work of an IAM engineer: getting people the right access when they join, changing it when they move, removing it when they leave, and proving who has access to what.

## What it covers

- Two domain controllers and DNS for `ad.nilefreight.com`
- OU design and naming standards
- Joiner-Mover-Leaver automation in PowerShell from an HR feed
- Role-based access to file shares (AGDLP)
- Group Policy: password policies and a workstation baseline
- Separate admin accounts, Protected Users and Windows LAPS
- Delegated Helpdesk rights
- Auditing, access-review and hygiene reports
- Troubleshooting runbooks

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
| 15 | Final review and demo | ⏳ Next | |

## Repository layout

| Folder | Contents |
| --- | --- |
| `docs/` | One doc per task, with screenshots in `docs/images/` |
| `build/` | PowerShell scripts that build the lab |
| `data/` | Fictional HR feed and role matrix used by the lifecycle scripts |
| `lifecycle/` | Joiner, Mover and Leaver scripts |
| `reports/` | Access and hygiene report script |
| `runbooks/` | Troubleshooting runbooks for common helpdesk and IAM tickets |
