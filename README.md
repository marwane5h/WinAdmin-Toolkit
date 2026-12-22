# WinAdmin Toolkit (Lite)

PowerShell tools for Windows Server and Active Directory administration.

## Tools

| Script | What it does |
|---|---|
| `Get-DiskSpaceReport.ps1` | Disk usage of local or remote computers, exported to CSV |
| `Get-InactiveADUsers.ps1` | AD users inactive for X days or never logged on |

## Requirements

- Windows PowerShell 5.1
- Active Directory module (for the AD report)
- Permissions to query the target computers or domain

## Installation

Download the ZIP (**Code > Download ZIP**) and extract it, then run in PowerShell from that folder:

```powershell
Get-ChildItem .\Free\*.ps1 | Unblock-File
Set-ExecutionPolicy -Scope Process RemoteSigned
```

## Usage

```powershell
.\Free\Get-DiskSpaceReport.ps1
.\Free\Get-DiskSpaceReport.ps1 -ComputerName SERVER1, SERVER2
.\Free\Get-InactiveADUsers.ps1 -Days 60
```

## Note

`LastLogonDate` is replicated with a delay of up to about 14 days.
Test in a lab before using in production.
