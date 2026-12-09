$ErrorActionPreference = 'Stop'

$packageName = 'bosh-cli'
$exeName     = 'bosh.exe'
$toolsDir      = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
    PackageName  = $packageName
    FileFullPath = "$toolsDir\$exeName"
    Url64          = 'https://github.com/cloudfoundry/bosh-cli/releases/download/v7.11.4/bosh-cli-7.11.4-windows-amd64.exe'
    Checksum64     = '469114531f9c7ffbf2d63ba8767bfee3826def89f22789048843ee18fe4652be'
    ChecksumType = 'sha256'
}
Get-ChocolateyWebFile @packageArgs
