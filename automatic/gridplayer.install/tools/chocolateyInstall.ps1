$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'GridPlayer*'
  url64bit       = 'https://github.com/vzhd1701/gridplayer/releases/download/v0.5.5/GridPlayer-0.5.5-win64-install.exe'
  checksum64     = '3c13ac01723d7783d44264dcc7311fe01b1f8b535a1dae7398eea8b9cd899595'
  checksumType64 = 'sha256'
  # Inno Setup
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
