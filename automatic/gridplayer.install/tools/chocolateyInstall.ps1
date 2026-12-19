$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'GridPlayer*'
  url64bit       = 'https://github.com/vzhd1701/gridplayer/releases/download/v0.7.0/GridPlayer-0.7.0-win64-install.exe'
  checksum64     = 'e93ffd0bce99914ce6b9f1a91210de03fe0defdfabdedb91b9a02f78c7f4687b'
  checksumType64 = 'sha256'
  # Inno Setup
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
