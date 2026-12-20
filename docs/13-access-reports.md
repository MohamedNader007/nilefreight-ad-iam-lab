# Task 13 - Access and Hygiene Reports

## Goal
Audit the domain: check privileged groups and the users who have access to them, accounts with "Password never expires", orphan accounts, accounts terminated in HR but still enabled in AD, and disabled users that are still in groups. Then fix what I found and run the report again to prove it.

## The script
`reports/13-Get-AccessReport.ps1` runs 5 checks and saves every finding as a row in `C:\Lab\reports\access-report.csv`.

| Check | What it looks for |
|---|---|
| A. Privileged group | Members of Domain Admins, Enterprise Admins and Schema Admins (with -Recursive, so nested groups are included) |
| B. Password never expires | Enabled users with PasswordNeverExpires |
| C. Orphan account | Enabled users in Staff whose EmployeeID isn't in the HR feed |
| D. Leaver still enabled | Users terminated in the HR feed but still enabled in AD |
| E. Disabled user in groups | Disabled users that are still members of groups |

To test the report, I planted 2 findings: an orphan account (temp.contractor) and a user with "Password never expires" (sherif.wahba).

## Findings and remediation

| # | Finding | Risk | Fix | Status |
|---|---|---|---|---|
| F1 | temp.contractor is an orphan account | Not in the HR feed, so the Leaver will never disable it | Disabled, moved to Disabled Users, description added | Fixed |
| F2 | sherif.wahba has "Password never expires" | If the password leaks, it works forever | Removed the flag | Fixed |
| F3 | localadmin on CL01 is a local admin with a fixed password | LAPS doesn't manage it | Disabled it in lusrmgr.msc | Fixed |

The 4 privileged group members (Administrator and adm-mohamed.nader) are expected, but they should be reviewed on every run in case someone new is added.

## Why an orphan account is dangerous
Because we know nothing about it. It's not in the HR feed, so nobody owns it and the Leaver will never disable it.

## Why disable and not delete
For auditing purposes, and in case we need it back again.

## Checks D and E found nothing
That's good. It means my Leaver script worked well.

## How I found localadmin
While installing RSAT on CL01 in Task 12, I ran `net localgroup Administrators` and found a local admin account called localadmin that LAPS doesn't manage. I disabled it in lusrmgr.msc.

## Testing
- First run: Privileged group 4, Password never expires 1, Orphan account 1
- After fixing F1 and F2: Privileged group 4 only
- lusrmgr.msc on CL01 shows localadmin as disabled

Before:

![Report before](images/t13-report-before.png)

After:

![Report after](images/t13-report-after.png)

![localadmin disabled](images/t13-localadmin-disabled.png)
