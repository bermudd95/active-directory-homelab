<#
.SYNOPSIS
  Lab offboarding helper for ironwood.lab (scaffold).

.DESCRIPTION
  Disables an AD user, removes group memberships (except Domain Users), and moves
  the account to a Terminated OU. Lab use only.

.NOTES
  Requires the ActiveDirectory PowerShell module.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [string]$SamAccountName,

    [Parameter(Mandatory = $false)]
    [string]$TerminatedOU = "OU=Terminated,OU=Users,OU=IRONWOOD,DC=ironwood,DC=lab"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
    throw "ActiveDirectory module not found. Install RSAT or run on a domain controller."
}

Import-Module ActiveDirectory

$user = Get-ADUser -Identity $SamAccountName -Properties MemberOf

if ($PSCmdlet.ShouldProcess($SamAccountName, "Disable and move to Terminated OU")) {
    Disable-ADAccount -Identity $user

    foreach ($membership in $user.MemberOf) {
        $group = Get-ADGroup -Identity $membership
        if ($group.Name -ne "Domain Users") {
            Remove-ADGroupMember -Identity $group -Members $user -Confirm:$false
        }
    }

    Move-ADObject -Identity $user.DistinguishedName -TargetPath $TerminatedOU
    Write-Host "Offboarded $SamAccountName -> disabled, groups cleared, moved to $TerminatedOU"
}
