# Phase 3 notes

## Access groups (planned)

| Group | Purpose |
| --- | --- |
| GG_RDP_Users | Allowed interactive RDP to designated targets |
| GG_SSH_Users | Allowed SSH to hosts running OpenSSH Server |

## GPO backlog

| GPO name (draft) | Setting focus | Link target |
| --- | --- | --- |
| GPO_Password_Baseline | Password length/complexity/history; lockout | Domain or domain controllers as appropriate |
| GPO_Workstation_Baseline | Example: drive map or desktop / logon message | Workstations OU |

## Troubleshooting

```text
gpupdate /force
gpresult /r
gpresult /h gpresult.html
```
