# Install GhostFrame on Windows

## Download

Use the official [GhostFrame GitHub Releases page](https://github.com/Carlos21062009/ghostframe/releases). Download only an installer attached to a release in this repository.

If the Releases page does not yet contain a release, the installer has not been published there.

## Installation steps

1. Download the Windows installer from the selected release.
2. Confirm that its version matches the release title and notes.
3. Verify its SHA-256 checksum using the command below and the value published in the release.
4. Run the installer and follow the on-screen instructions.
5. Launch GhostFrame from the Start menu or desktop shortcut, if one was created.

```powershell
Get-FileHash .\GhostFrame-Setup-1.3.0.exe -Algorithm SHA256
```

## Windows security prompts

Only run installers obtained from the official Releases page. If Windows SmartScreen or antivirus software displays a warning, do not disable protection blindly. Verify the download source and checksum, then investigate the warning before proceeding.

## Troubleshooting

When reporting an installation problem, include:
- Windows edition and version (`winver`);
- GhostFrame installer version;
- the exact error message;
- the step that triggered the error.

Redact personal information and credentials from all logs and screenshots.
