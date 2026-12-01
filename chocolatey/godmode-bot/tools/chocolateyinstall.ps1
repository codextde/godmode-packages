$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://usegodmode.com/download/windows/0.2.84/x64?src=choco'
  checksum64     = 'd9320a75abea94064f93a07a37fbd5c14f90827833e14756adc96a00f53cfea9'
  checksumType64 = 'sha256'
  softwareName   = 'Godmode Bot*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
