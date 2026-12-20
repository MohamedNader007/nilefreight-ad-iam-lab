# RB4 - Read or Rotate a LAPS Password

**Who:** Helpdesk (DL_LAPS_Workstations_Read), Domain Admins
**Tools:** PowerShell on the helpdesk workstation or DC01

## Symptom
- The helpdesk needs local admin on a user's workstation (for example, to install a driver), or
- A LAPS password was exposed (shown in a chat, email or screenshot).

## Validate
- There must be a ticket for that specific computer. Read only the password of the computer you're working on.

## Diagnose / Read the password
```powershell
Get-LapsADPassword -Identity CL01 -AsPlainText
```
- **DecryptionStatus: Success**: you can read it.
- **DecryptionStatus: Unauthorized**:
  - You aren't in DL_LAPS_Workstations_Read, or you were added recently and need to sign out and in (RB5).
  - Or the password was encrypted before the decryptor was changed in the GPO. The decryptor can't change for an old password, so rotate it (below).

## Fix / Rotate
If the password was used or exposed:
```powershell
Set-LapsADPasswordExpirationTime -Identity CL01
```
Then restart the computer (or wait for the next policy refresh) so it sets a new password.

## Verify
```powershell
Get-LapsADPassword -Identity CL01
```
PasswordUpdateTime is new and AuthorizedDecryptor is NILEFREIGHT\DL_LAPS_Workstations_Read. Don't use -AsPlainText when you only need to check.

## Document
Ticket note: computer, why you needed the password, and that it was rotated. Never paste the password in the ticket.
