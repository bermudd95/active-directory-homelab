# Active Directory Home Lab

> Active Directory home lab — from domain setup to PowerShell-automated onboarding workflows. Built as a foundation for enterprise IT support and future AD attack detection.

**Domain:** `ironwood.lab`

---

## Overview

Hands-on Active Directory lab in VMware aimed at core enterprise IT administration skills. Work is organized in phases: domain setup, PowerShell-assisted onboarding/offboarding, then remote access and Group Policy. Longer term, the same lab can support AD-focused detection practice.

## Motivation

Active Directory is central to enterprise identity and a common attack surface. Admin-side experience supports both IT operations and later detection of techniques such as Kerberoasting or credential theft—only inside this isolated lab.

## Architecture

| Component | Details |
| --- | --- |
| **Hypervisor** | VMware |
| **Domain Controller** | Windows Server 2022 (Evaluation) |
| **Client Machine** | Windows 10/11 (domain-joined) |
| **Domain Name** | `ironwood.lab` |
| **NetBIOS** | `IRONWOOD` |
| **Network** | Host-only / NAT (VMware) — isolated lab segment |
| **Scripting** | PowerShell (Active Directory module) |

Details: [`docs/architecture.md`](docs/architecture.md).

## Repository structure

```text
active-directory-homelab/
├── README.md
├── LICENSE
├── docs/
│   ├── scope.md
│   ├── architecture.md
│   └── lessons-learned.md
├── phase-1-setup/
├── phase-2-onboarding/
│   └── scripts/   # New-ADUserOnboard.ps1, Disable-ADUserOffboard.ps1
└── phase-3-remote-access/
```

## Phase status

| Phase | Status |
| --- | --- |
| 1 — Domain setup & AD navigation | In progress |
| 2 — Onboarding / offboarding + PowerShell | Planned / scripts staged |
| 3 — Remote access & GPO | Planned |
| Future — AD attack detection (Elastic/Sysmon) | Roadmap only |

See each `phase-*/README.md` for the current checklist.

## Tools

VMware, Windows Server 2022, Windows 10/11, PowerShell, ADUC, GPMC, OpenSSH (Phase 3).

## Related projects

| Project | Description |
| --- | --- |
| [Blackridge SIEM Lab](https://github.com/bermudd95/blackridge-siem-lab) | SOC / SIEM simulation + converged LP |
| [SOC Attack Detection Labs](https://github.com/bermudd95/soc-attack-detection-labs) | Detection / IR lab series |

## Disclaimer

Isolated home lab for education and portfolio use. No production systems are targeted. Any future attack simulations stay inside this lab.

## Author

**Danny Bermudez**  
Cybersecurity Professional | U.S. Navy Veteran

- [Portfolio](https://soc-seceng-portfolio.vercel.app)
- [GitHub](https://github.com/bermudd95)
