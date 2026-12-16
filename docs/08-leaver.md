# Task 8 – Leaver

**Status:** Done
**Method:** PowerShell script ([lifecycle/08-Invoke-Leaver.ps1](../lifecycle/08-Invoke-Leaver.ps1))

## What I did

Wrote the Leaver script. For each employee marked `Terminated` in the HR file whose account is still enabled, it:

- disables the account
- resets the password to a random value that nobody knows
- logs every group the user was in, then removes them from those groups
- writes the leaving date in the description and clears the manager
- moves the account to `Disabled Users`

The account is not deleted.

![Disabled Users](images/t8-disabled-users.png)

## Validation

```
PS> Get-ADUser -Filter * -SearchBase "OU=Disabled Users,OU=NileFreight,DC=ad,DC=nilefreight,DC=com" -Properties Description, MemberOf | Select-Object Name, Enabled, Description, MemberOf
Name          Enabled Description                 MemberOf
Rania Soliman   False Leaver 2026-12-16 - HR feed {}
Marwan Khalil   False Leaver 2026-12-16 - HR feed {}
Ramy Mostafa    False Leaver 2026-12-16 - HR feed {}

PS> Get-Content "C:\Task 8\leavers.log"
2026-12-16,rania.soliman,GG_Finance_Staff
2026-12-16,marwan.khalil,GG_Operations_Staff
2026-12-16,ramy.mostafa,GG_Sales_Staff
```

Running the script a second time does nothing, because the accounts are already disabled.

## Notes

- **How it finds leavers:** from the HR feed status, if it's `Terminated`. It also checks that the account is still enabled, because someone might have already disabled it, and so running the script again doesn't process the same people twice.
- **Why disable and not delete:** for audit purposes, so we can check which groups the user belonged to and what actions they might have taken. Also, the employee might be rehired.
- **Why reset the password:** it's defense in depth. If anything leads to the account being enabled again, the user still can't sign in, because the password was changed.
- **Why log the groups before removing them:** for audit purposes, so we can answer later what access the user had when they left. The log is kept outside the repo.
