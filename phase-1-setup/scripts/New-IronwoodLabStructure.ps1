<#
.SYNOPSIS
  Creates baseline OUs and security groups for the ironwood.lab Phase 1 structure.

.DESCRIPTION
  Idempotent-style helpers: skips objects that already exist.
  Run on IRONWOOD-DC01 (or a management host with RSAT + rights) after domain promotion.

.NOTES
  Lab only. Domain: ironwood.lab
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$DomainDN = "DC=ironwood,DC=lab",
    [string]$OrgOUName = "IRONWOOD"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
    throw "ActiveDirectory module not found. Install RSAT or run on the domain controller."
}
Import-Module ActiveDirectory

function Ensure-OU {
    param(
        [string]$Name,
        [string]$Path,
        [string]$Description = ""
    )
    $existing = Get-ADOrganizationalUnit -Filter "Name -eq '$Name'" -SearchBase $Path -SearchScope OneLevel -ErrorAction SilentlyContinue
    if ($existing) {
        Write-Host "OU exists: $Name under $Path"
        return $existing
    }
    if ($PSCmdlet.ShouldProcess("$Name,$Path", "New-ADOrganizationalUnit")) {
        return New-ADOrganizationalUnit -Name $Name -Path $Path -Description $Description -ProtectedFromAccidentalDeletion $true -PassThru
    }
}

function Ensure-Group {
    param(
        [string]$Name,
        [string]$Path,
        [string]$Description,
        [ValidateSet("Security")]
        [string]$GroupCategory = "Security",
        [ValidateSet("Global", "DomainLocal", "Universal")]
        [string]$GroupScope = "Global"
    )
    $existing = Get-ADGroup -Filter "Name -eq '$Name'" -ErrorAction SilentlyContinue
    if ($existing) {
        Write-Host "Group exists: $Name"
        return $existing
    }
    if ($PSCmdlet.ShouldProcess($Name, "New-ADGroup")) {
        return New-ADGroup -Name $Name -SamAccountName $Name -GroupCategory $GroupCategory -GroupScope $GroupScope -Path $Path -Description $Description -PassThru
    }
}

$org = Ensure-OU -Name $OrgOUName -Path $DomainDN -Description "Ironwood lab organizational root"

$users = Ensure-OU -Name "Users" -Path $org.DistinguishedName -Description "User objects"
$null = Ensure-OU -Name "Employees" -Path $users.DistinguishedName
$null = Ensure-OU -Name "Contractors" -Path $users.DistinguishedName
$null = Ensure-OU -Name "Terminated" -Path $users.DistinguishedName

$groups = Ensure-OU -Name "Groups" -Path $org.DistinguishedName -Description "Security groups"
$computers = Ensure-OU -Name "Computers" -Path $org.DistinguishedName
$null = Ensure-OU -Name "Workstations" -Path $computers.DistinguishedName
$null = Ensure-OU -Name "Servers" -Path $computers.DistinguishedName
$null = Ensure-OU -Name "Service Accounts" -Path $org.DistinguishedName

Ensure-Group -Name "GG_IT_Admins" -Path $groups.DistinguishedName -Description "IT administrators (role)"
Ensure-Group -Name "GG_HelpDesk" -Path $groups.DistinguishedName -Description "Help desk operators (role)"
Ensure-Group -Name "GG_Employees" -Path $groups.DistinguishedName -Description "Standard employees (role)"
Ensure-Group -Name "GG_Contractors" -Path $groups.DistinguishedName -Description "Contractors (role)"
Ensure-Group -Name "GG_RDP_Users" -Path $groups.DistinguishedName -Description "Allowed RDP access"
Ensure-Group -Name "GG_SSH_Users" -Path $groups.DistinguishedName -Description "Allowed SSH access"

Write-Host "Ironwood lab OU/group structure ensured under $DomainDN"
