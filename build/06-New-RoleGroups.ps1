$csv = Import-CSV -Path "C:\Task 5\role_matrix.csv"
$Groups = $csv.Groups -split ";" | Sort-Object -Unique
$path = "OU=Role Groups,OU=Groups,OU=NileFreight,DC=ad,DC=nilefreight,DC=com"
ForEach($group in $Groups){

if(Get-ADGroup -Filter "Name -eq '$group'"){
    Write-Output "Exists: $group"
}
else{
New-ADGroup -Name $group -Path $path -GroupScope Global -GroupCategory Security
Write-Output "Created: $group"

}
}
