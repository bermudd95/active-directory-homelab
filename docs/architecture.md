# Architecture

## Domain

| Item | Value |
| --- | --- |
| DNS name | `ironwood.lab` |
| NetBIOS | `IRONWOOD` |
| Forest functional level | Windows Server 2016+ (as set at promotion) |
| Domain controller | Single DC lab (Windows Server 2022 Evaluation) |

> Lab-only namespace. Not registered on the public internet.

## Logical layout (target)

```text
ironwood.lab
├── Domain Controllers
│   └── IRONWOOD-DC01
├── IRONWOOD
│   ├── Users
│   │   ├── Employees
│   │   ├── Contractors
│   │   └── Terminated
│   ├── Groups
│   │   ├── Role groups (e.g. GG_HelpDesk, GG_IT_Admins)
│   │   └── Access groups (e.g. GG_RDP_Users, GG_SSH_Users)
│   ├── Computers
│   │   ├── Workstations
│   │   └── Servers
│   └── Service Accounts
```

Exact OU names may evolve during Phase 1; record final names in phase notes.

## Virtual machines

| Role | Hostname (planned) | OS | Notes |
| --- | --- | --- | --- |
| Domain controller | `IRONWOOD-DC01` | Windows Server 2022 Eval | AD DS, DNS |
| Client | `IRONWOOD-WS01` | Windows 10/11 | Domain-joined user workstation |

## Network (VMware)

| Setting | Lab approach |
| --- | --- |
| Primary mode | Host-only or isolated custom VMnet for DC + client |
| Optional NAT | Management access from host only when needed |
| DNS | Clients point to DC for `ironwood.lab` resolution |
| Internet | Not required for core AD exercises |

Draw or attach a simple diagram here when available (screenshot or exported figure under `docs/` or phase screenshot folders).

## Identity principles used in the lab

- Separate **role groups** (who someone is) from **access groups** (what they can reach)
- Prefer disable + OU move for offboarding rather than immediate hard delete
- Document privileged accounts; avoid daily use of Domain Admin for routine tasks
