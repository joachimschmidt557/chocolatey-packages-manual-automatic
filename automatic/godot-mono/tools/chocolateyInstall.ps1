
$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url32 = 'https://github.com/godotengine/godot-builds/releases/download/4.8-rc2/Godot_v4.8-rc2_mono_win32.zip'
$url64 = 'https://github.com/godotengine/godot-builds/releases/download/4.8-rc2/Godot_v4.8-rc2_mono_win64.zip'
$checksum32   = 'fa004bca0d3653729a02bf1664f5d677b9e1b09640e381ce916fd4e8dace2731'
$checksum64   = '43b58a0fc639486b3d46c9cc4bda0c638abc37fc0ab72203ebef9e78040af66d'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir

  url            = $url32
  url64bit       = $url64

  checksum       = $checksum32
  checksumType   = 'sha256'
  checksum64     = $checksum64
  checksumType64 = 'sha256'
}

# Remove older Godot versions first
Get-Item "$toolsDir\Godot*.exe" | Remove-Item -Force

Install-ChocolateyZipPackage @packageArgs

# Make a nicer shim
$longFileName = Get-Item "$toolsDir\Godot*\Godot*.exe" | Select-Object -last 1
Install-BinFile -Name "godot" -Path "$longFileName"

New-Item "$longFileName.ignore" -ItemType "file"
