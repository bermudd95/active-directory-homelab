<#
.SYNOPSIS
  Lab onboarding helper for ironwood.lab (scaffold).

.DESCRIPTION
  Creates a enabled AD user in a target OU and adds optional group memberships.
  Intended for the Active Directory Home Lab only. Expand after Phase 1 OUs exist.

.NOTES
  Requires the ActiveDirectory PowerShell module and appropriate rights on the DC.
  Do not store production passwords in scripts. Prefer SecureString prompts.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [string]$SamAccountName,

    [Parameter(Mandatory = $true)]
    [string]$GivenName,

    [Parameter(Mandatory = $true)]
    [string]$Surname,

    [Parameter(Mandatory = $false)]
    [string]$UserPrincipalName,

    [Parameter(Mandatory = $false)]
    [string]$Path = "OU=Employees,OU=Users,OU=IRONWOOD,DC=ironwood,DC=lab",

    [Parameter(Mandatory = $false)]
    [string[]]$Groups = @(),

    [Parameter(Mandatory = $false)]
    [SecureString]$Password
)

$ErrorActionPreference = "Stop"

if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
    throw "ActiveDirectory module not found. Install RSAT or run on a domain controller."
}

Import-Module ActiveDirectory

if (-not $UserPrincipalName) {
    $UserPrincipalName = "$SamAccountName@ironwood.lab"
}

if (-not $Password) {
    $Password = Read-Host -AsSecureString -Prompt "Password for $SamAccountName"
}

$displayName = "$GivenName $Surname"

if ($PSCmdlet.ShouldProcess($SamAccountName, "New-ADUser onboarding")) {
    New-ADUser `
        -SamAccountName $SamAccountName `
        -UserPrincipalName $UserPrincipalName `
        -Name $displayName `
        -GivenName $GivenName `
        -Surname $Surname `
        -DisplayName $displayName `
        -Path $Path `
        -AccountPassword $Password `
        -ChangePasswordAtLogon $true `
        -Enabled $true

    foreach ($group in $Groups) {
        Add-ADGroupMember -Identity $group -Members $SamAccountName
    }

    Write-Host "Onboarded $SamAccountName ($UserPrincipalName) in $Path"
}
