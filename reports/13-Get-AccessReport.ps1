$report = @()

# Check A: privileged groups
$groups = "Domain Admins", "Enterprise Admins", "Schema Admins"
foreach ($g in $groups) {
    $members = Get-ADGroupMember -Identity $g -Recursive
    foreach ($m in $members) {
        $report += [PSCustomObject]@{ Check = "Privileged group"; User = $m.SamAccountName; Detail = $g }
    }
}

# Check B: password never expires
$users = Get-ADUser -Filter "Enabled -eq 'True' -and PasswordNeverExpires -eq 'True'"
foreach ($u in $users) {
    $report += [PSCustomObject]@{ Check = "Password never expires"; User = $u.SamAccountName; Detail = $u.DistinguishedName }
}

# Check C: orphan accounts
$hr = Import-Csv -Path "C:\Task 5\hr_feed_day2.csv"
$hrIds = $hr.EmployeeID
$staff = Get-ADUser -Filter "Enabled -eq 'True'" -SearchBase "OU=Staff,OU=NileFreight,DC=ad,DC=nilefreight,DC=com" -Properties EmployeeID
foreach ($s in $staff) {
    if ( $hrIds -notcontains $s.employeeID ) {
        $report += [PSCustomObject]@{ Check = "Orphan account"; User = $s.SamAccountName; Detail = "Not in HR feed" }
    }
}

# Check D: terminated in HR but still enabled in AD
$leavers = $hr | Where-Object { $_.Status -eq "Terminated" }
foreach ($l in $leavers) {
    $user = Get-ADUser -Filter "EmployeeID -eq '$($l.EmployeeID)'"
    if ( $user.Enabled ) {
        $report += [PSCustomObject]@{ Check = "Leaver still enabled"; User = $user.SamAccountName; Detail = $l.EmployeeID }
    }
}

# Check E: disabled users still in groups
$disabled = Get-ADUser -Filter "Enabled -eq 'False'" -SearchBase "OU=NileFreight,DC=ad,DC=nilefreight,DC=com" -Properties MemberOf
foreach ($d in $disabled) {
    if ( $d.MemberOf) {
        $report += [PSCustomObject]@{ Check = "Disabled user in groups"; User = $d.SamAccountName; Detail = "$($d.MemberOf.Count) groups" }
    }
}

$report | Export-Csv -Path "C:\Lab\reports\access-report.csv" -NoTypeInformation
$report | Group-Object Check | Select Name, Count
