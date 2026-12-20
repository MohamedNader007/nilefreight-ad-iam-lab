# RB2 - User Can't Open a Shared Folder

**Who:** Helpdesk, sysadmin
**Tools:** File Explorer, Effective Access on FS01, ADUC

## Symptom
A user says "I can't open the Finance folder" or "the folder isn't there".

## Validate
- Check that the user should have access. Access comes from their role group (GG) in the role matrix, not from asking. If they need new access, it needs their manager's approval.

## Diagnose
1. Ask what they see:
   - The folder isn't shown at all: Access-Based Enumeration (ABE) is hiding it because they have no permission.
   - "Access is denied": they see it but NTFS blocks them.
   - "Windows cannot access \\FS01": a network or sign-in problem, not permissions.
2. On FS01: folder > Properties > Security > Advanced > **Effective Access** > select the user > **View effective access**. The "Access limited by" column tells you if it's the share or the NTFS permissions.
3. In ADUC check the user's **Member Of**: are they in the right GG group, and is that GG inside the folder's DL group (AGDLP)?

## Fix
- User is missing from the role group: add them to the correct GG (after approval). Never add a user straight to the folder's DL group or to the folder.
- GG isn't in the DL group: add it (sysadmin).
- If the group was just changed: see RB5 (sign out and sign in).

## Verify
- Effective Access shows the expected permissions.
- The user signs out and in, opens \\FS01\Shares and sees the folder.

## Document
Ticket note: user, folder, what was missing (group or nesting), who approved, what you changed.
