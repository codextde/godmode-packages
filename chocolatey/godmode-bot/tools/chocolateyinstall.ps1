$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://usegodmode.com/download/windows/0.2.90/x64?src=choco'
  checksum64     = '45799b7355a77cac3fb7f693e136446a2bc1466a8fb88652ddf84b7ba9fee7fc'
  checksumType64 = 'sha256'
  softwareName   = 'Godmode Bot*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
