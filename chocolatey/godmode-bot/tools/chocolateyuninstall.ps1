$ErrorActionPreference = 'Stop'

[array]$key = Get-UninstallRegistryKey -SoftwareName 'Godmode Bot*'

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    $uninstaller = $_.UninstallString -replace '^"|"$', '' -replace '"\s.*$', ''
    Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName -FileType 'exe' -SilentArgs '/S' -ValidExitCodes @(0) -File $uninstaller
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means."
} else {
  Write-Warning "$($key.Count) matches found, nothing was uninstalled. Uninstall Godmode Bot from Apps and Features."
}
