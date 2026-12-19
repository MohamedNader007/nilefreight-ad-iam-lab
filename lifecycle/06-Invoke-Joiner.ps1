$employees = import-csv -Path "C:\Task 5\hr_feed.csv" 
$dn = "OU=Staff,OU=NileFreight,DC=ad,DC=nilefreight,DC=com"
$matrix = import-csv -Path "C:\Task 5\role_matrix.csv"
foreach ($emp in $employees){
    $sam = "$($($emp.FirstName).toLower()).$($($emp.LastName).toLower())"
    $ou = "OU=$($emp.Department),OU=$($emp.Location),$dn"
    if ($emp.Status -eq "Active"){
        
        if(Get-ADUser -Filter "EmployeeID -eq '$($emp.EmployeeID)'"){
            Write-Host "Exists: $sam"
        }
        else{
            $base = $sam
            $n = 2
            while (Get-ADUser -Filter "SamAccountName  -eq '$sam'") {
                $sam = "$base$n"
                $n++
            }
            $plain    = "Nf-" + (Get-Random -Minimum 10000000 -Maximum 99999999) + "!"
            $Password = ConvertTo-SecureString $plain -AsPlainText -Force
            $manager = $null
            if($emp.ManagerEmployeeID){
               $manager = Get-ADUser -Filter "EmployeeID -eq '$($emp.ManagerEmployeeID)'"
            }
            New-ADUser -Name "$($emp.FirstName) $($emp.LastName)"  -Path $ou -AccountPassword $Password -Enabled $true -ChangePasswordAtLogon $true -Department $($emp.Department) -Title $($emp.Title) -EmployeeID $($emp.EmployeeID) -SamAccountName $sam -UserPrincipalName "$sam@nilefreight.com" -EmailAddress "$sam@nilefreight.com" -GivenName $emp.FirstName -Surname $emp.LastName -Office $emp.Location 
            if($manager){
                Set-ADUser -Identity $sam -Manager $manager

            }

            $role = $matrix | Where-Object { $_.Department -eq $emp.Department -and $_.Title -eq $emp.Title }
            $groups = $role.Groups -split ";"
            foreach($group in $groups){
            Add-ADGroupMember -Identity $group -Members $sam
            
            }
            Add-Content -Path "C:\Lab\temp-passwords\joiners.csv" -Value "$sam,$plain"
            Write-Host "Created: $sam"

        }
    }
    else{
        Write-Host "$sam status isn't active"
    }

}
