# Task 11 - Admin Accounts, Protected Users and LAPS

## Goal
Set up a separate admin account, protect it with Protected Users, and set up LAPS on the workstations.

## What I configured

| Item | Setting |
|---|---|
| adm-mohamed.nader | In Admin\Admin Accounts, member of Domain Admins and Protected Users |
| Built-in Administrator | Kept out of Protected Users as the break-glass account |
| Schema Admins | I was added only to update the schema for LAPS, then removed |
| WKS - LAPS (linked to Workstations) | Backup directory: Active Directory, complexity: all character types, length 14, age 30 days |

## Why a separate admin account
For auditing purposes. Let's say we have 5 domain administrators. If all of them managed the domain using the Administrator account, we can't verify who did what. So instead we make a domain admin account for each one of them.

## Protected Users
Protected Users are forced to authenticate using Kerberos only, not NTLM. I kept the Administrator account out of it because it's our break-glass account: if Kerberos stops working, accounts in Protected Users can't sign in at all.

## Why Schema Admins only temporarily
To follow the just-in-time idea, like PIM. I needed it so I could update the AD schema for LAPS, then I removed myself.

## LAPS
It makes sure that each workstation's local administrator has a unique password, so the same password won't be reused across all workstations. The password changes automatically every 30 days.

## Problems I faced
None.

## Testing
- `whoami /groups` as adm-mohamed.nader shows Protected Users and Domain Admins.
- `Get-LapsADPassword -Identity CL01 -AsPlainText` on DC01 shows a 14-character password for the local Administrator, an expiry 30 days later, Source: EncryptedPassword and AuthorizedDecryptor: Domain Admins.
- If a LAPS password is exposed, `Set-LapsADPasswordExpirationTime -Identity CL01` forces the workstation to change it.

![LAPS GPO](images/t11-laps-gpo.png)
