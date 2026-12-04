# Phase 1 scripts (`ironwood.lab`)

Run **on the domain controller** (or a joined admin workstation with RSAT) after AD DS promotion.

| Script | Purpose |
| --- | --- |
| `New-IronwoodLabStructure.ps1` | OUs + role/access groups under `OU=IRONWOOD` |
| `New-IronwoodSampleUsers.ps1` | Sample employees/contractor for practice |
| `Invoke-IronwoodAdminTasks.ps1` | Password reset, unlock, disable/enable helpers |

## Suggested order

```powershell
# From an elevated PowerShell session with AD module available:
Set-ExecutionPolicy -Scope Process Bypass -Force

cd C:\path\to\phase-1-setup\scripts

# Preview first
.\New-IronwoodLabStructure.ps1 -WhatIf
.\New-IronwoodLabStructure.ps1

.\New-IronwoodSampleUsers.ps1 -WhatIf
.\New-IronwoodSampleUsers.ps1

.\Invoke-IronwoodAdminTasks.ps1 -SamAccountName jsmith -Action Show
.\Invoke-IronwoodAdminTasks.ps1 -SamAccountName jsmith -Action ResetPassword
```

## Safety

- Lab domain only (`ironwood.lab`).
- Do not commit real passwords.
- Prefer `-WhatIf` before the first live run.
