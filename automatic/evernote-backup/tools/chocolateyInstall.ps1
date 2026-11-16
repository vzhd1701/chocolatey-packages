$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = Split-Path -Parent $MyInvocation.MyCommand.Definition
  url64bit       = 'https://github.com/vzhd1701/evernote-backup/releases/download/1.15.0/bin_evernote_backup_1.15.0_win_x64.zip'
  checksum64     = 'febe5e0a90bcfd9ff79bfafd14814fab22b35225ddf3bde2930a1b87c227c0aa'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
