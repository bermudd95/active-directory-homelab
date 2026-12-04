# Active Directory Home Lab

> Active Directory home lab — from domain setup to PowerShell-automated onboarding workflows. Built as a foundation for enterprise IT support and future AD attack detection.

**Domain:** `ironwood.lab`

---

## Overview

This project is a hands-on Active Directory lab environment built in VMware, designed to develop and demonstrate core enterprise IT administration skills. It progresses through three phases — from basic domain setup to PowerShell-automated user lifecycle management to remote access configuration — mirroring real-world IT support workflows used in corporate environments.

The long-term vision is to expand this lab into an Active Directory attack detection environment, bridging IT operations with security operations and detection engineering.

## Motivation

Active Directory is the backbone of enterprise identity and access management — and a primary attack surface in corporate environments. Understanding AD from the admin side builds the foundation for both IT support operations and, eventually, detecting adversarial techniques like Kerberoasting, Pass-the-Hash, and Golden Ticket attacks.

This lab was built to:

- Gain hands-on experience with AD administration in a corporate-style environment
- Develop and document repeatable onboarding/offboarding workflows
- Automate common IT tasks using PowerShell
- Create SOP documentation that reflects real-world IT support standards
- Establish a foundation for future AD-focused threat detection and security monitoring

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

A detailed architecture diagram and network layout live in [`docs/architecture.md`](docs/architecture.md).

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
│   ├── README.md
│   ├── notes.md
│   └── screenshots/
├── phase-2-onboarding/
│   ├── README.md
│   ├── screenshots/
│   ├── scripts/
│   │   ├── New-ADUserOnboard.ps1
│   │   └── Disable-ADUserOffboard.ps1
│   └── sop/
│       ├── onboarding-sop.md
│       └── offboarding-sop.md
└── phase-3-remote-access/
    ├── README.md
    ├── notes.md
    └── screenshots/
```

## Phases

### Phase 1: Domain Setup & AD Navigation — In progress

- Install and configure Windows Server 2022 as a domain controller
- Promote the server to DC and configure AD DS for `ironwood.lab`
- Create organizational units (OUs), user accounts, and security groups
- Practice core admin tasks: password resets, account lockouts, account disabling
- Explore Group Policy basics

See [`phase-1-setup/README.md`](phase-1-setup/README.md).

### Phase 2: Onboarding & Offboarding Workflows — Planned

- Join a Windows 10/11 client VM to the domain
- Simulate full user onboarding: account creation → group assignment → GPO application → domain login verification
- Simulate user offboarding: disable account → remove groups → move to a Terminated OU
- Write PowerShell automation for onboarding and offboarding
- Document both workflows as formal SOPs

See [`phase-2-onboarding/README.md`](phase-2-onboarding/README.md).

### Phase 3: Remote Access & Group Policy — Planned

- Configure Remote Desktop with AD-authenticated access
- Install and configure OpenSSH Server with AD authentication
- Manage access through AD security groups (for example `SSH_Users`, `RDP_Users`)
- Enforce Group Policy Objects: password policy, drive mapping, software deployment patterns
- Troubleshoot GPO application with `gpresult /r`

See [`phase-3-remote-access/README.md`](phase-3-remote-access/README.md).

### Future: AD Attack Detection (security extension) — Roadmap

- Integrate Elastic Security / Sysmon for endpoint telemetry
- Simulate common AD attacks (Kerberoasting, Pass-the-Hash, DCSync) in the isolated lab only
- Write custom detection rules (KQL/EQL) mapped to MITRE ATT&CK
- Connect findings to the broader SOC detection portfolio

## Tools & technologies

- **VMware** — hypervisor for VM management
- **Windows Server 2022** — domain controller and AD DS
- **Windows 10/11** — domain-joined client
- **PowerShell** — AD administration and automation
- **Active Directory Users and Computers (ADUC)** — GUI AD management
- **Group Policy Management Console (GPMC)** — GPO creation and management
- **OpenSSH** — remote access with AD authentication (Phase 3)

## Key learnings

Documented in [`docs/lessons-learned.md`](docs/lessons-learned.md) and updated as each phase is completed. Includes mistakes, troubleshooting steps, and practical insights.

## Related projects

| Project | Description |
| --- | --- |
| [Blackridge SIEM Lab](https://github.com/bermudd95/blackridge-siem-lab) | Interactive SOC / SIEM simulation with triage agent and converged LP module |
| [SOC Attack Detection Labs](https://github.com/bermudd95/soc-attack-detection-labs) | Hands-on detection, IR, and threat-intel lab series |

## Disclaimer

All work is performed in an isolated home-lab environment for education and portfolio development. No production systems or third-party networks are targeted. Attack simulations, when added, remain inside this controlled lab only.

## Author

**Danny Bermudez**  
Cybersecurity Professional | U.S. Navy Veteran

- [Portfolio](https://soc-secengportfolio.vercel.app)
- [GitHub](https://github.com/bermudd95)
