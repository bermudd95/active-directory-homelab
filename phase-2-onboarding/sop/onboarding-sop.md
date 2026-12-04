# SOP — User onboarding (`ironwood.lab`)

**Status:** Draft (aligned with Phase 2 script scaffold)  
**Audience:** Lab operator / help-desk style workflow practice

## Purpose

Create a standard employee account in Active Directory, assign baseline groups, and verify the account is usable on a domain-joined workstation.

## Prerequisites

- Domain `ironwood.lab` is online
- Operator has rights to create users in the Employees OU and modify target groups
- Client workstation available for login test (Phase 2)

## Procedure

1. Confirm ticket / request details: name, department, required access groups.
2. Choose `SamAccountName` per lab naming convention (document the convention in Phase 1 notes once finalized).
3. Run `New-ADUserOnboard.ps1` **or** complete the equivalent steps in ADUC:
   - Create user in the Employees OU
   - Set UPN `@ironwood.lab`
   - Require password change at next logon
   - Add role/access groups
4. Verify object in ADUC (correct OU, group membership, account enabled).
5. On a domain-joined PC, sign in as the new user and confirm password-change prompt and desktop access.
6. Record completion in the lab notes or ticket log.

## Rollback

- Disable the account and follow the offboarding SOP if the request was created in error.
