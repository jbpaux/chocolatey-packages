$ErrorActionPreference = 'Stop'

$packageName = 'bosh-cli'
$exeName     = 'bosh.exe'
$toolsDir      = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
    PackageName  = $packageName
    FileFullPath = "$toolsDir\$exeName"
    Url64          = 'https://github.com/cloudfoundry/bosh-cli/releases/download/v7.11.5/bosh-cli-7.11.5-windows-amd64.exe'
    Checksum64     = 'cbffca6d95737d5b72ac01a4458970720c7896df79910b0cd2f748651e51e27e'
    ChecksumType = 'sha256'
}
Get-ChocolateyWebFile @packageArgs
