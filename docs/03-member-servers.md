# Task 3 – Join FS01 and CL01 to the domain

**Status:** Done
**Method:** GUI

## What I did

- Built FS01 (Windows Server 2025, 10.10.10.20) with an extra 20 GB disk for the file shares later.
- Built CL01 (Windows 11 Pro, 10.10.10.100).
- Set static IPs and pointed DNS on both machines to the DCs only (10.10.10.10, 10.10.10.11).
- Joined both machines to `ad.nilefreight.com` using the domain Administrator account.

![Computers container](images/t3-computers-container.png)

## Validation

```
FS01> whoami
nilefreight\administrator
FS01> nltest /sc_verify:ad.nilefreight.com
Trusted DC Name \\DC02.ad.nilefreight.com
Trust Verification Status = 0 0x0 NERR_Success

CL01> whoami
nilefreight\administrator
CL01> nltest /sc_verify:ad.nilefreight.com
Trusted DC Name \\DC01.ad.nilefreight.com
Trust Verification Status = 0 0x0 NERR_Success
```

## Problem I hit

After the join, FS01 showed up on DC02 but not on DC01. There was a replication problem between the two DCs, so I forced a sync and FS01 appeared on DC01. `repadmin /replsummary` showed 0 failures after that.

## Notes

- **DNS points to the DCs only:** the DCs are also the DNS servers for my domain. The router (10.10.10.1) doesn't know anything about `ad.nilefreight.com`, so the join and logins would fail.
- **Local admin vs domain admin:** `FS01\Administrator` is a local admin and only works on that machine. `NILEFREIGHT\Administrator` is a domain admin and is stored in AD, so it works on all domain machines.
- **Don't log in with Domain Admin on user machines:** the credentials can be stored in memory, and if that machine gets hacked the attacker gets the whole domain. I'll fix this in Task 11 with separate admin accounts.
- **Computers container:** new machines go to the default `Computers` container. It's a container and not an OU, so I can't link GPOs to it. I'll move them to the right OUs in Task 4.
