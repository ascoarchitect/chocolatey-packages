$packageArgs = @{
  packageName            = "$env:chocolateyPackageName"
  url                    = 'https://www.dahuasecurity.com/asset/upload/uploads/soft/20210211/1278542_General_SMARTPSS-Win64_En_IS_V2.003.0000004.0.R.201021.zip'
  checksum               = '8a28b37175fe62097f4015b01442e9b1ff5dfff019cc55d0d4f25e2d31caf96d'
  checksumType           = 'sha256'
  UnzipLocation          = "$env:TMP"
}
Install-ChocolateyZipPackage @packageArgs

$packageArgs = @{
  packageName            = "$env:chocolateyPackageName"
  FileType               = 'exe'
  SilentArgs             = '/S'
  File                   = "$env:TMP\General_SMARTPSS-Win64_En_IS_V2.003.0000004.0.R.201021.exe"
}
Install-ChocolateyInstallPackage @packageArgs
