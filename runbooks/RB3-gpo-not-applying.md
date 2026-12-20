# RB3 - GPO Not Applying

**Who:** Sysadmin
**Tools:** gpresult, gpupdate, Group Policy Management on DC01

## Symptom
A setting from a GPO isn't working on a computer, for example the screen doesn't lock or the P: drive is missing.

## Validate
- Find which GPO should apply and whether it's a **Computer** setting (like screen lock) or a **User** setting (like the drive map).

## Diagnose
1. On the computer run `gpresult /r`.
   - USER SETTINGS shows the user GPOs. COMPUTER SETTINGS only shows when PowerShell runs as administrator.
   - Is the GPO under **Applied Group Policy Objects**? If it's under "filtered out", check why.
2. In Group Policy Management check where the GPO is linked:
   - Computer settings work only if the GPO is linked to the OU where the **computer** is (Workstations).
   - User settings work only if it's linked to the OU where the **user** is (Staff).
3. Check the setting itself: for screen lock, `reg query HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System /v InactivityTimeoutSecs` should show 0x384 (900 seconds).

## Fix
- Wrong link: link the GPO to the right OU.
- Settings not there yet: run `gpupdate /force`. Computer settings often need a **restart**, and user settings need a **sign out and sign in**.

## Verify
- `gpresult /r` shows the GPO under Applied, and the setting works (or the registry value is there).

## Document
Ticket note: computer/user, GPO name, what was wrong (link, restart, settings), what you did.
