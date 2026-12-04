# Scope

## In scope

- Building and documenting an isolated Active Directory lab under the `ironwood.lab` domain
- Domain controller install and promotion (Windows Server 2022 Evaluation)
- OU, group, and user object design suitable for a small corporate-style org
- Day-to-day admin tasks (password reset, unlock, disable, group membership)
- PowerShell automation for onboarding and offboarding
- SOP-style documentation for IT support workflows
- Remote access controls (RDP / OpenSSH) tied to AD groups
- Baseline Group Policy (password, lockout, simple desktop/drive policies)

## Out of scope (current phases)

- Production or internet-facing AD
- Hybrid Azure AD / Entra ID join (may be noted later as optional stretch)
- Real malware, real phishing, or activity against systems outside the lab
- Multi-forest / multi-domain trusts (unless added deliberately later)

## Security extension (roadmap)

Attack simulation and detection work stays in the same isolated VMware network. Techniques of interest include Kerberoasting, Pass-the-Hash, and DCSync-style activity, with Sysmon/Elastic visibility and ATT&CK-mapped detections. That work does not begin until Phases 1–3 provide a stable identity baseline.
