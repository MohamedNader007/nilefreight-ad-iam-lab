# Task 6 – Joiner

**Status:** Done
**Method:** PowerShell scripts ([build/06-New-RoleGroups.ps1](../build/06-New-RoleGroups.ps1), [lifecycle/06-Invoke-Joiner.ps1](../lifecycle/06-Invoke-Joiner.ps1))

## What I did

- Added `nilefreight.com` as a UPN suffix, so users sign in with the same name as their email.
- Wrote a script that reads the role matrix and creates the 13 role groups in `Groups\Role Groups`.
- Wrote the Joiner script. For each Active employee in the HR file that doesn't have an account yet, it:
  - creates the user in `Staff\<Location>\<Department>` with a `first.last` logon name
  - fills in employee ID, department, title, office, email and UPN (`@nilefreight.com`)
  - sets the manager from the HR file
  - adds the user to the groups for their job title from the role matrix
  - gives a random temporary password that must be changed at first logon
- Tested it on the 10-row test file first, then ran it on all 250 employees.

![First logon](images/t6-first-logon.png)

## Validation

```
PS> (Get-ADUser -Filter * -SearchBase "OU=Staff,OU=NileFreight,DC=ad,DC=nilefreight,DC=com").Count
250

PS> Get-ADUser sherif.wahba -Properties MemberOf, Manager | Select-Object MemberOf, Manager
MemberOf : {CN=GG_Sales_Staff,OU=Role Groups,...}
Manager  : CN=Amr Sabry,OU=Sales,OU=Cairo,OU=Staff,...

PS> Get-ADUser -Filter "SamAccountName -like '*2'" | Select-Object Name, SamAccountName
Christine Fawzy  christine.fawzy2
Nada Osman       nada.osman2
```

Running the script a second time prints `Exists` for every employee and creates nothing.

## Notes

- **Why match on EmployeeID:** it's a unique identifier and can't be duplicated, while two employees can have the same name.
- **Duplicate names:** if two employees have the same first and last name, the second one gets a number (`christine.fawzy2`). Without this, the second account wouldn't be created, and the first employee would also get the second one's groups and manager, which breaks the principle of least privilege.
- **Temporary passwords:** users must change the password at first logon so they're the only ones who know it, which also keeps accountability. Each user gets a different random password. The passwords are saved outside the repo, because credentials should never be published.
