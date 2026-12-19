$employees = Import-Csv -Path "C:\Task 5\hr_feed_day2.csv"
$logPath = "C:\Task 8\leavers.log"
$today = Get-Date -Format yyyy-MM-dd

foreach ($emp in $employees){
    $user = Get-ADUser -Filter "EmployeeID -eq '$($emp.EmployeeID)'" -Properties MemberOf

    if($emp.Status -eq "Terminated" -and $user.Enabled){
        $sam = $user.SamAccountName

        Disable-ADAccount -Identity $user

        $plain    = "Nf-" + (Get-Random -Minimum 10000000 -Maximum 99999999) + "!"
        $Password = ConvertTo-SecureString $plain -AsPlainText -Force
        Set-ADAccountPassword -Identity $user -Reset -NewPassword $Password

        foreach($groupDN in $user.MemberOf){
            $groupName = (Get-ADGroup -Identity $groupDN).Name
            Add-Content -Path $logPath -Value "$today,$sam,$groupName"
            Remove-ADGroupMember -Identity $groupDN -Members $user -Confirm:$false
        }

        Set-ADUser -Identity $user -Description "Leaver $today - HR feed" -Clear Manager
        Move-ADObject -Identity $user -TargetPath "OU=Disabled Users,OU=NileFreight,DC=ad,DC=nilefreight,DC=com"

        Write-Host "Leaver: $sam"
    }
}
