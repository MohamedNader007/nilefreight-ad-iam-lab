$employees = Import-Csv -Path "C:\Task 5\hr_feed_day2.csv"
$matrix = Import-Csv -Path "C:\Task 5\role_matrix.csv"
foreach ($emp in $employees){
    if($emp.Status -eq "Active"){
        $user = Get-ADUser -Filter "EmployeeID -eq '$($emp.EmployeeID)'" -Properties Department,Title,Office 
        if($user){
        if($user.Department -ne $emp.Department -or $user.Title -ne $emp.Title -or $user.Office -ne $emp.Location){
            $oldrole = $matrix | Where-Object {$_.Department -eq $user.Department -and $_.Title -eq $user.Title}
            $newrole = $matrix | Where-Object {$_.Department -eq $emp.Department -and $_.Title -eq $emp.Title}
            $oldGroups = $oldrole.Groups -split ";"
            $newGroups = $newrole.Groups -split ";"
            Write-Host "Mover: $($user.SamAccountName)  $($user.Department)/$($user.Title)/$($user.Office) -> $($emp.Department)/$($emp.Title)/$($emp.Location)"

            foreach($group in $oldGroups){

                if($newGroups -notcontains $group){
                        Remove-ADGroupMember -Identity $group -Members $user -Confirm:$false 
                }
            
            }

            foreach($group in $newGroups){

                if($oldGroups -notcontains $group){
                        Add-ADGroupMember -Identity $group -Members $user -Confirm:$false 
                }
            
            }
            $manager = $null
            if($emp.ManagerEmployeeID){
                
                $manager = Get-ADUser -Filter "EmployeeID -eq '$($emp.ManagerEmployeeID)'"
            
            }

            Set-ADUser -Identity $user -Department $emp.Department -Title $emp.Title -Office $emp.Location -Manager $manager 

            $newOU = "OU=$($emp.Department),OU=$($emp.Location),OU=Staff,OU=NileFreight,DC=ad,DC=nilefreight,DC=com"

            if ($user.Department -ne $emp.Department -or $user.Office -ne $emp.Location) {
                Move-ADObject -Identity $user -TargetPath $newOU 
            }
           
        }

    }
    }

}
