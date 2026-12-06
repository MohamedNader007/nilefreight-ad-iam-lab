# Task 4 – OU structure

**Status:** Done
**Method:** PowerShell script ([build/04-New-OUStructure.ps1](../build/04-New-OUStructure.ps1))

## What I did

- Wrote a script that builds the whole OU tree under `NileFreight` (27 OUs).
- Every OU is protected from accidental deletion.
- The script can be run more than once. If an OU already exists it prints `Exists` and moves on.
- Moved FS01 to `Devices\Servers` and CL01 to `Devices\Workstations\Cairo`.

![OU structure](images/t4-ou-structure.png)

## Validation

First run: 27 `Created:` lines. Second run: 27 `Exists:` lines with no errors.

```
PS> Get-ADComputer -Filter * | Select Name, DistinguishedName
DC01  CN=DC01,OU=Domain Controllers,DC=ad,DC=nilefreight,DC=com
DC02  CN=DC02,OU=Domain Controllers,DC=ad,DC=nilefreight,DC=com
CL01  CN=CL01,OU=Cairo,OU=Workstations,OU=Devices,OU=NileFreight,DC=ad,DC=nilefreight,DC=com
FS01  CN=FS01,OU=Servers,OU=Devices,OU=NileFreight,DC=ad,DC=nilefreight,DC=com
```

## Notes

- **Why OUs:** Group Policies can be linked to OUs but not to containers like the default `Users` and `Computers`. OUs also let me delegate rights to the Helpdesk later (Task 12).
- **Why Staff\Site\Department:** when someone changes department or site, the Mover script (Task 7) just moves them to the matching OU. It also lets me apply different GPOs per site if needed.
- **Why a function:** the function doesn't just create the OU, it checks first if the OU already exists and prints a message either way. That way I write the logic once and the script can be run again without errors.
- **Protected from accidental deletion:** nobody can delete an OU by mistake. You have to remove the protection first.
- **Naming:** I used `Staff` and `Devices` instead of `Users` and `Computers` so they don't get mixed up with the default containers.

## What was hard

It took me some time to understand the logic of the function, especially building the full DN of each OU from its name and the parent path.
