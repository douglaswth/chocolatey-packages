$ErrorActionPreference = 'Stop';

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileFullPath   = "$toolsDir\aws-iam-authenticator.exe"
  url64bit       = 'https://github.com/kubernetes-sigs/aws-iam-authenticator/releases/download/v0.7.25/aws-iam-authenticator_0.7.25_windows_amd64.exe'
  checksum64     = 'a57c04ef0272020ed8560cc76d3d526c57e34f724499dafe41e0689d01e5cb3e'
  checksumType64 = 'sha256'
}

Get-ChocolateyWebFile @packageArgs
