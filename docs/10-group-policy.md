# Task 10 - Group Policy Baseline

## Goal
Configure GPOs for users and computers, like account password policies and screen lock after inactivity.

## What I configured

| GPO | Linked to | Settings |
|---|---|---|
| Default Domain Policy | ad.nilefreight.com | Min length 12, complexity on, history 24, min age 1 day, max age 90 days, lockout after 5 attempts for 15 minutes |
| WKS - Screen Lock | Devices\Workstations | Machine inactivity limit 900 seconds (Computer Configuration) |
| USR - Drive Map P | Staff | P: mapped to \\FS01\Shares (User Configuration, Drive Maps) |

## Why the password policy is in the Default Domain Policy
Because it won't work otherwise. The password policy for domain accounts only works from a GPO linked to the domain. If I link it to an OU it doesn't affect domain accounts.

## Why these values
To help mitigate brute force. A longer password is harder to guess, and the lockout stops someone from trying many passwords on the same account.

## Why separate GPOs
So in case something goes wrong it's easier to spot where the problem is and fix it. The prefix in the name (WKS, USR) shows what the GPO applies to.

## Why Workstations for the screen lock and Staff for the drive map
The screen lock is for workstations, regardless of which user is using them, so it's in Computer Configuration and linked to the Workstations OU. The drive map is for users, regardless of which workstation they are using, so it's in User Configuration and linked to the Staff OU where the users are.

## Script change
The old Joiner and Leaver scripts generated a temp password of 10 characters, while the new policy requires at least 12. I changed the random number from 6 to 8 digits, so the password is 12 characters.

## Testing
- `Get-ADDefaultDomainPasswordPolicy` on DC01 shows MinPasswordLength 12, LockoutThreshold 5 and PasswordHistoryCount 24.
- On CL01, `gpresult /r` shows USR - Drive Map P applied to the user.
- After restarting CL01, the registry value InactivityTimeoutSecs is 0x384 (900 seconds). Before the restart it wasn't there, because computer settings apply at startup.
- Christine and Fady get a P: drive, and because of ABE from Task 9 they only see the folders they have access to.

![Password policy](images/t10-password-policy.png)

![P: drive](images/t10-p-drive.png)
