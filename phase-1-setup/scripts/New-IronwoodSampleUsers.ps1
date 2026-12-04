<#
.SYNOPSIS
  Creates a small set of sample users for ironwood.lab admin practice.

.DESCRIPTION
  Users are created enabled with ChangePasswordAtLogon. Password is prompted once
  and applied to all sample accounts (lab convenience only).

.NOTES
  Adjust -Path DNs if your OU layout differs from New-IronwoodLabStructure.ps1.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$EmployeeOU = "OU=Employees,OU=Users,OU=IRONWOOD,DC=ironwood,DC=lab",
    [string]$ContractorOU = "OU=Contractors,OU=Users,OU=IRONWOOD,DC=ironwood,DC=lab",
    [SecureString]$Password
)

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

if (-not $Password) {
    $Password = Read-Host -AsSecureString -Prompt "Temporary password for all sample users"
}

$samples = @(
    @{ Sam = "jsmith"; Given = "Jordan"; Sur = "Smith"; OU = $EmployeeOU; Groups = @("GG_Employees") }
    @{ Sam = "alee"; Given = "Alex"; Sur = "Lee"; OU = $EmployeeOU; Groups = @("GG_Employees", "GG_HelpDesk") }
    @{ Sam = "rpatel"; Given = "Riley"; Sur = "Patel"; OU = $EmployeeOU; Groups = @("GG_Employees", "GG_IT_Admins") }
    @{ Sam = "cnguyen"; Given = "Casey"; Sur = "Nguyen"; OU = $ContractorOU; Groups = @("GG_Contractors") }
)

foreach ($s in $samples) {
    $existing = Get-ADUser -Filter "SamAccountName -eq '$($s.Sam)'" -ErrorAction SilentlyContinue
    if ($existing) {
        Write-Host "User exists: $($s.Sam)"
        continue
    }

    $upn = "$($s.Sam)@ironwood.lab"
    $display = "$($s.Given) $($s.Sur)"

    if ($PSCmdlet.ShouldProcess($s.Sam, "New-ADUser")) {
        New-ADUser `
            -SamAccountName $s.Sam `
            -UserPrincipalName $upn `
            -Name $display `
            -GivenName $s.Given `
            -Surname $s.Sur `
            -DisplayName $display `
            -Path $s.OU `
            -AccountPassword $Password `
            -ChangePasswordAtLogon $true `
            -Enabled $true

        foreach ($g in $s.Groups) {
            Add-ADGroupMember -Identity $g -Members $s.Sam -ErrorAction SilentlyContinue
        }
        Write-Host "Created $($s.Sam) in $($s.OU)"
    }
}
