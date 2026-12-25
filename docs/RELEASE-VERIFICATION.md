# Release Verification

Always download GhostFrame installers from the official [GitHub Releases page](https://github.com/Carlos21062009/ghostframe/releases).

## GhostFrame 1.3.0 installer checksum

The SHA-256 checksum of the installer supplied for release preparation is:

```text
d24e4006b03b3b6906421cc9354559d60cbae959b59f5e5d4f646b1c374b3689
```

Verify a downloaded installer in PowerShell:

```powershell
Get-FileHash .\GhostFrame-Setup-1.3.0.exe -Algorithm SHA256
```

The calculated hash must match the value above exactly. A checksum helps detect accidental file changes; it does not prove that an installer is safe or identify its publisher. Prefer signed releases and publish the signing certificate details when code signing is configured.
