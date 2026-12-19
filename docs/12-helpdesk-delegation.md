# Task 12 - Helpdesk Delegation

## Goal
To delegate repetitive tasks to the helpdesk, such as resetting passwords, unlocking accounts and reading LAPS passwords, without making them Domain Admins.

## What I configured

| Group (Domain Local, in Admin\Admin Groups) | Members | Permission |
|---|---|---|
| DL_AD_Staff_PasswordReset | GG_IT_Helpdesk | On the Staff OU, user objects: Reset password, Read/Write pwdLastSet, Read/Write lockoutTime (Delegation of Control Wizard) |
| DL_LAPS_Workstations_Read | GG_IT_Helpdesk, Domain Admins | On the Workstations OU: read LAPS passwords (`Set-LapsADReadPasswordPermission`) and decrypt them (WKS - LAPS GPO: Configure authorized password decryptors) |

Reset password is a common task in the wizard. Unlock isn't, so I made a custom task with Read/Write on the lockoutTime property.

## Why not add the helpdesk to Domain Admins
Because that would violate the principle of least privilege (PoLP). They only need a few tasks, not full control of the domain.

## Why the Staff OU and not the whole domain
Because if we did that, the helpdesk would be able to reset admins' passwords.

## Why two DL groups
One for resetting passwords and unlocking accounts, and one for reading LAPS. Each group holds one permission, so I can give one of them to someone without the other.

## LAPS decryptor
The CL01 password was encrypted for Domain Admins before I set the new decryptor in the GPO, and the decryptor can't change after a password is encrypted. So I had to reset the password with `Set-LapsADPasswordExpirationTime -Identity CL01` and restart CL01, and the new password was encrypted for DL_LAPS_Workstations_Read. LAPS only allows one decryptor, which is why Domain Admins is also in this group.

## Testing
I installed RSAT (AD tools) on CL01 and signed in as ehab.gaber (member of GG_IT_Helpdesk):

- Unlock christine.fawzy after locking her account with 5 wrong passwords: worked
- Reset christine.fawzy's password: worked
- Reset adm-mohamed.nader's password: Access is denied
- Create a new user in Staff: the option isn't shown
- `Get-LapsADPassword -Identity CL01`: DecryptionStatus Success

After adding Domain Admins to DL_LAPS_Workstations_Read, I had to sign out and sign in again before I could decrypt the password myself.

![Unlock as helpdesk](images/t12-unlock.png)

![Access denied on admin account](images/t12-access-denied.png)
