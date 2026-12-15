# Task 7 – Mover

**Status:** Done
**Method:** PowerShell script ([lifecycle/07-Invoke-Mover.ps1](../lifecycle/07-Invoke-Mover.ps1))

## What I did

- Added a day-2 HR feed (`data/hr_feed_day2.csv`) with 5 movers, 3 leavers and 3 new joiners.
- Wrote the Mover script. For each Active employee that already has an account, it compares the department, title and office in AD with the HR file. If anything changed, it:
  - removes the old role groups that the new role doesn't have
  - adds the new role groups that the user doesn't have yet
  - updates the department, title, office and manager
  - moves the user to the new OU, only if the department or site changed
- Tested it with `-WhatIf` first, then ran it for real.
- Ran the Joiner on the same file, and it created the 3 new joiners and skipped the leavers.

| Employee | Change | Groups removed | Groups added | Moved OU |
| --- | --- | --- | --- | --- |
| christine.fawzy | Sales → Finance | GG_Sales_Staff | GG_Finance_Staff | Yes |
| karim.ramadan | HR → Sales | GG_HR_Staff | GG_Sales_Staff | Yes |
| marwa.hafez | Cairo → Alexandria | – | – | Yes |
| kareem.mohamed | Promoted to Supervisor | – | GG_Operations_Supervisors | No |
| mai.mansour | Helpdesk → SysAdmin | GG_IT_Helpdesk | GG_IT_SysAdmins | No |

## Validation

```
PS> Get-ADUser christine.fawzy -Properties Department, Title, MemberOf, Manager
Department        : Finance
Title             : Accountant
DistinguishedName : CN=Christine Fawzy,OU=Finance,OU=Cairo,OU=Staff,...
MemberOf          : {CN=GG_Finance_Staff,OU=Role Groups,...}
Manager           : CN=Fady Saad,OU=Finance,OU=Cairo,OU=Staff,...
```

Running the script a second time prints nothing, because AD already matches the HR file.

## Notes

- **How it finds movers:** it matches each employee by EmployeeID and compares the department, title and office in AD with the HR file. If any of them is different, the employee is a mover.
- **Why only remove the groups that changed:** some groups are in both the old and new role, which is normal. It doesn't make sense to remove a group and add the same one again.
- **Why some users didn't move OU:** Mai and Kareem are still in the same department and site. Only their job title changed, so they stay in the same OU and only their groups change.
- **Why removing old groups matters:** otherwise the user keeps the access of the old role and the new role at the same time, which breaks the principle of least privilege.

## What was hard

The part that took time was organizing the logic of the script and the order of the steps.
