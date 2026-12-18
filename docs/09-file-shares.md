# Task 9 - File Shares with AGDLP

## Goal
Define which files and folders each group can access and what actions they can take on them.

## Folder structure on FS01
E:\Shares is shared as \\FS01\Shares. Inside it there is a folder for each department (Finance, HR, IT, Operations, Sales) and a Public folder. Each department folder has a Managers folder inside it.

| Folder | Group | Permission |
|---|---|---|
| Public | DL_FS01_Public_R (all GG_*_Staff groups) | Read & execute |
| Public | DL_FS01_Public_RW (GG_HR_Staff) | Modify |
| &lt;Dept&gt; | DL_FS01_&lt;Dept&gt;_RW (GG_&lt;Dept&gt;_Staff) | Modify |
| &lt;Dept&gt;\Managers | DL_FS01_&lt;Dept&gt;-Managers_RW (GG_&lt;Dept&gt;_Managers) | Modify |

Operations-Managers also has GG_Operations_Supervisors.

## Why DL groups and not GG groups directly
It's easier to manage. For example, all staff can read the Public folder. Instead of adding many global groups to that folder, I add them to one domain local group and add this DL group to the folder.

Also, if I assigned global groups directly to folders and later wanted to give another GG access, I would have to edit the NTFS settings themselves. If the folder has thousands of files this is impractical and can cause issues. With DL groups I just add the new GG to the DL group in Active Directory without touching the file server.

## Share permissions vs NTFS
The share is set to Authenticated Users: Change, so any user with a domain account can reach the share itself. Access to the folders inside it is controlled by NTFS, where I decide which folders each user can or can't access.

## Why I disabled inheritance on Managers folders instead of using Deny
If I used Deny on the staff group, managers would be blocked too, because managers are also members of the staff group and Deny takes priority. So I disabled inheritance on the Managers folders, removed the staff DL group and added the managers DL group.

## Access-Based Enumeration (ABE)
ABE hides the folders a user doesn't have access to. It's not enough on its own because it only hides folders. If NTFS permissions were open, a user who knows the path could still open the folder. The real protection is NTFS.

## Problems I faced
I didn't know about the SMB session. After changing permissions, Christine still saw all folders until she signed out and signed in again.

## Testing
I tested from CL01 with two users:

- christine.fawzy (Finance Staff): sees only Finance and Public, can create files in Finance, can't create files in Public, doesn't see Finance\Managers. Effective Access on Sales shows no permissions.
- fady.saad (Finance Manager): sees Finance\Managers and can create files in it.

![Christine's view](images/t9-christine-view.png)

![Effective Access](images/t9-effective-access.png)
