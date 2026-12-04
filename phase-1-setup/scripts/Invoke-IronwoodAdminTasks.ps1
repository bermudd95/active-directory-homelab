<#
.SYNOPSIS
  Demonstrates common AD admin tasks against a sample account (lab practice).

.DESCRIPTION
  Supports password reset, unlock, disable, and enable for a given SamAccountName.
  Use against disposable sample users only.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [string]$SamAccountName,

    [Parameter(Mandatory = $true)]
    [ValidateSet("ResetPassword", "Unlock", "Disable", "Enable", "Show")]
    [string]$Action,

    [SecureString]$NewPassword
)

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

$user = Get-ADUser -Identity $SamAccountName -Properties LockedOut, Enabled, BadLogonCount, LastLogonDate, MemberOf

switch ($Action) {
    "Show" {
        $user | Select-Object SamAccountName, Enabled, LockedOut, BadLogonCount, LastLogonDate, DistinguishedName
        $user.MemberOf
    }
    "ResetPassword" {
        if (-not $NewPassword) {
            $NewPassword = Read-Host -AsSecureString -Prompt "New password for $SamAccountName"
        }
        if ($PSCmdlet.ShouldProcess($SamAccountName, "Set-ADAccountPassword + unlock")) {
            Set-ADAccountPassword -Identity $user -NewPassword $NewPassword -Reset
            Set-ADUser -Identity $user -ChangePasswordAtLogon $true
            Unlock-ADAccount -Identity $user -ErrorAction SilentlyContinue
            Write-Host "Password reset for $SamAccountName"
        }
    }
    "Unlock" {
        if ($PSCmdlet.ShouldProcess($SamAccountName, "Unlock-ADAccount")) {
            Unlock-ADAccount -Identity $user
            Write-Host "Unlocked $SamAccountName"
        }
    }
    "Disable" {
        if ($PSCmdlet.ShouldProcess($SamAccountName, "Disable-ADAccount")) {
            Disable-ADAccount -Identity $user
            Write-Host "Disabled $SamAccountName"
        }
    }
    "Enable" {
        if ($PSCmdlet.ShouldProcess($SamAccountName, "Enable-ADAccount")) {
            Enable-ADAccount -Identity $user
            Write-Host "Enabled $SamAccountName"
        }
    }
}
