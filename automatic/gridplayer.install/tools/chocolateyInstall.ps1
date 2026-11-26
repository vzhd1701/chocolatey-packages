$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'GridPlayer*'
  url64bit       = 'https://github.com/vzhd1701/gridplayer/releases/download/v0.6.0/GridPlayer-0.6.0-win64-install.exe'
  checksum64     = 'b45d6040a3eee51084e6001ab52b7e46a2cce1d78b8c7abee14ae783005ca6fc'
  checksumType64 = 'sha256'
  # Inno Setup
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
