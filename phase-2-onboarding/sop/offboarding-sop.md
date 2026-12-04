# SOP — User offboarding (`ironwood.lab`)

**Status:** Draft (aligned with Phase 2 script scaffold)

## Purpose

Disable access promptly, remove group-based entitlements, and retain the account object in a Terminated OU for a hold period before any future deletion policy.

## Prerequisites

- Confirmed offboarding authority (lab simulation: operator decision)
- Rights to disable users, modify group membership, and move objects

## Procedure

1. Identify the account (`SamAccountName`) and confirm it is the correct object.
2. Run `Disable-ADUserOffboard.ps1` **or** perform manually:
   - Disable the account
   - Remove memberships except required defaults (e.g. Domain Users)
   - Move to the Terminated OU
3. End active sessions if the account is signed in (RDP / workstation) when applicable.
4. Verify in ADUC: disabled, Terminated OU, groups removed.
5. Document completion.

## Notes

- Prefer disable + retain over immediate delete during the lab learning phase.
- Service accounts and privileged accounts need a separate, stricter checklist when introduced.
