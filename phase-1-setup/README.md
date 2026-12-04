# Phase 1 — Domain setup & AD navigation

**Status:** In progress  
**Domain:** `ironwood.lab`  
**DC hostname (planned):** `IRONWOOD-DC01`

## Objectives

1. Deploy Windows Server 2022 Evaluation in VMware
2. Assign a static lab IP and set the hostname
3. Install AD DS and promote to domain controller for `ironwood.lab`
4. Verify DNS and domain health basics
5. Create an initial OU and group model
6. Create sample users and practice password reset, unlock, and disable
7. Open Group Policy Management and review Default Domain Policy (read-only first)

## Checklist

- [ ] VM created (CPU/RAM/disk sized for Server 2022 Eval)
- [ ] Hostname set to `IRONWOOD-DC01` (or final chosen name)
- [ ] Static IP + DNS pointing to itself after promotion
- [ ] AD DS role installed
- [ ] Domain `ironwood.lab` created / server promoted
- [ ] Admin tools available (ADUC, ADAC, GPMC)
- [ ] Base OUs created (Users / Groups / Computers / Terminated as designed)
- [ ] Sample security groups created
- [ ] Sample users created and tested (login may wait for Phase 2 client)
- [ ] Password reset / unlock / disable practiced and noted
- [ ] Screenshots captured under `screenshots/`
- [ ] Notes updated in `notes.md`

## Scripts

PowerShell helpers live in [`scripts/`](scripts/):

- `New-IronwoodLabStructure.ps1` — OUs and groups
- `New-IronwoodSampleUsers.ps1` — sample accounts
- `Invoke-IronwoodAdminTasks.ps1` — reset / unlock / disable practice

See [`scripts/README.md`](scripts/README.md).

## Evidence

Store screenshots with short descriptive names, for example:

- `01-server-manager-ad-ds.png`
- `02-promotion-wizard-ironwood.png`
- `03-aduc-ou-structure.png`

## References

- [Microsoft: Install AD DS](https://learn.microsoft.com/windows-server/identity/ad-ds/deploy/install-active-directory-domain-services-forest-or-domain)
- Lab architecture: [`../docs/architecture.md`](../docs/architecture.md)
