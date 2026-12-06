# 04-New-OUStructure.ps1
# Builds the Nile Freight OU tree under ad.nilefreight.com
#Skip OUs that already exists

$domainname = (Get-ADDomain).DistinguishedName
$sites = @("Cairo", "Alexandria")
$dept  = @("Sales", "Finance", "HR", "Operations", "IT")

function New-NFOU {
    param($Name, $Path)
    $dn = "OU=$Name,$Path"
    if (Get-ADOrganizationalUnit -Filter "distinguishedName -eq '$dn'") {
        Write-Output "Exists: $dn"
    }
    else {
        New-ADOrganizationalUnit -Name $Name -Path $Path -ProtectedFromAccidentalDeletion $true
        Write-Output "Created: $dn"
    }
}

# Top level
New-NFOU -Name "NileFreight" -Path $domainname

# Staff: one OU per site, one OU per department inside each site
New-NFOU -Name "Staff" -Path "OU=NileFreight,$domainname"
foreach ($site in $sites) {
    New-NFOU -Name $site -Path "OU=Staff,OU=NileFreight,$domainname"
    foreach ($department in $dept) {
        New-NFOU -Name $department -Path "OU=$site,OU=Staff,OU=NileFreight,$domainname"
    }
}

# Devices
New-NFOU -Name "Devices"      -Path "OU=NileFreight,$domainname"
New-NFOU -Name "Workstations" -Path "OU=Devices,OU=NileFreight,$domainname"
New-NFOU -Name "Cairo"        -Path "OU=Workstations,OU=Devices,OU=NileFreight,$domainname"
New-NFOU -Name "Alexandria"   -Path "OU=Workstations,OU=Devices,OU=NileFreight,$domainname"
New-NFOU -Name "Servers"      -Path "OU=Devices,OU=NileFreight,$domainname"

# Groups
New-NFOU -Name "Groups"          -Path "OU=NileFreight,$domainname"
New-NFOU -Name "Role Groups"     -Path "OU=Groups,OU=NileFreight,$domainname"
New-NFOU -Name "Resource Groups" -Path "OU=Groups,OU=NileFreight,$domainname"

# Admin
New-NFOU -Name "Admin"          -Path "OU=NileFreight,$domainname"
New-NFOU -Name "Admin Accounts" -Path "OU=Admin,OU=NileFreight,$domainname"
New-NFOU -Name "Admin Groups"   -Path "OU=Admin,OU=NileFreight,$domainname"

# Other
New-NFOU -Name "Service Accounts" -Path "OU=NileFreight,$domainname"
New-NFOU -Name "Disabled Users"   -Path "OU=NileFreight,$domainname"