# Phase 3 — Remote access & Group Policy

**Status:** Planned  
**Depends on:** Phases 1–2 (domain, users, at least one client)

## Objectives

1. Control RDP access with an AD group (e.g. `GG_RDP_Users`)
2. Install OpenSSH Server and restrict shell access with an AD group (e.g. `GG_SSH_Users`)
3. Implement baseline GPOs (password/lockout policy, optional drive map or desktop setting)
4. Validate policy application with `gpresult /r` and `/h`

## Checklist

- [ ] RDP restricted to designated group / OU scope
- [ ] OpenSSH installed and AD-backed access tested
- [ ] Password and lockout policy documented
- [ ] At least one non-default user GPO linked and verified
- [ ] Notes + screenshots captured

## Notes file

Use [`notes.md`](notes.md) for GPO GUIDs, link order, and troubleshooting.
