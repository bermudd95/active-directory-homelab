# Phase 2 — Onboarding & offboarding workflows

**Status:** Planned  
**Depends on:** Phase 1 domain healthy; Windows client ready to join `ironwood.lab`

## Objectives

1. Domain-join a Windows 10/11 client (`IRONWOOD-WS01`)
2. Define a standard onboarding path (account → groups → OU → first login)
3. Define a standard offboarding path (disable → group cleanup → Terminated OU)
4. Automate both paths with PowerShell (`scripts/`)
5. Publish SOPs under `sop/`

## Deliverables

| Path | Purpose |
| --- | --- |
| `scripts/New-ADUserOnboard.ps1` | Create user, set attributes, add groups, place in OU |
| `scripts/Disable-ADUserOffboard.ps1` | Disable, strip groups, move to Terminated, optional log |
| `sop/onboarding-sop.md` | Human-readable onboarding procedure |
| `sop/offboarding-sop.md` | Human-readable offboarding procedure |

## Checklist

- [ ] Client VM installed and updated enough for lab use
- [ ] Client joined to `ironwood.lab`
- [ ] Onboarding script tested against a disposable user
- [ ] Offboarding script tested against that user
- [ ] SOPs written and aligned with script behavior
- [ ] Screenshots for join, ADUC before/after, and script runs

## Safety

Scripts are for **lab only**. Review `-WhatIf` / confirmation patterns before any reuse outside this environment.
