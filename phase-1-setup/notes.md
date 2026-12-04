# Phase 1 notes

Working notes for domain setup. Keep passwords and privileged secrets out of this file (use a password manager; never commit lab Domain Admin passwords).

## Environment

| Item | Value |
| --- | --- |
| Domain | ironwood.lab |
| NetBIOS | IRONWOOD |
| DC hostname | IRONWOOD-DC01 (planned) |
| Hypervisor | VMware |
| Server OS | Windows Server 2022 Evaluation |

## Build log

### Session 1 — Scaffold only
- Repository structure and documentation created.
- Domain name selected: `ironwood.lab`.
- Next: create the Server 2022 VM and complete promotion.

## Commands / snippets worth keeping

```powershell
# After RSAT / AD tools are available on a management host (or on the DC):
Get-ADDomain
Get-ADDomainController
Get-ADForest
```

## Issues

| Date | Issue | Resolution |
| --- | --- | --- |
| | | |
