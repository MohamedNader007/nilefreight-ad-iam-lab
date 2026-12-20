# RB5 - User Added to a Group but Access Didn't Change

**Who:** Helpdesk, sysadmin
**Tools:** whoami, klist, ADUC

## Symptom
"You added me to the group but I still can't open it", or a user who moved department still sees the old department's folders.

## Validate
- In ADUC check the user's **Member Of**. The group change must actually be there.

## Diagnose
- Windows builds the list of a user's groups (the access token) at **sign in**. A user who was signed in before the change still has the old list.
- On the user's machine run `whoami /groups`. If the new group isn't listed, the session is old.
- If there are two DCs, the change may need a minute to replicate.

## Fix
- Ask the user to **sign out and sign in** again (a restart also works).
- For file shares, an open connection can show old results. Signing out closes it.

## Verify
- `whoami /groups` shows the new group.
- The user can open the folder (or no longer sees the old one).

## Document
Ticket note: user, group, that a sign out/in was needed.
