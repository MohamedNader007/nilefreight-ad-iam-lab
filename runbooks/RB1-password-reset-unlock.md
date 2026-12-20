# RB1 - Password Reset and Account Unlock

**Who:** Helpdesk (GG_IT_Helpdesk)
**Tools:** ADUC (dsa.msc) on the helpdesk workstation

## Symptom
A user calls and says "I can't log in" or "my account is locked".

## Validate
- Make sure the caller is really the user (for example, call them back on their number in AD or confirm with their manager). Never reset a password just because someone asked by chat or email.
- Find the user in ADUC and check they are in the Staff OU. The helpdesk can only reset Staff accounts, not admin accounts.

## Diagnose
- Right-click the user > **Reset Password**. The window shows **Account Lockout Status**: Locked out or Unlocked.
- Locked out: the user typed a wrong password 5 times (lockout policy). The account unlocks by itself after 15 minutes.
- Unlocked: the user forgot the password.

## Fix
- Locked out, user still knows the password: tick **Unlock the user's account** only.
- Forgot the password: set a temporary password (12+ characters), tick **User must change password at next logon**, and tick **Unlock** if it's locked.
- Give the temporary password to the user directly, not by email.

## Verify
- The user signs in and is asked to change the password.
- Reset Password window shows **Unlocked**.

## Document
Ticket note: user name, locked or forgotten, what you did, time. Don't write the password in the ticket.
