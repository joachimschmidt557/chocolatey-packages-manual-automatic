
$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url32 = 'https://github.com/godotengine/godot-builds/releases/download/4.8-rc3/Godot_v4.8-rc3_mono_win32.zip'
$url64 = 'https://github.com/godotengine/godot-builds/releases/download/4.8-rc3/Godot_v4.8-rc3_mono_win64.zip'
$checksum32   = '663f7b51e7427da0c96702d7eb959f5c645ba56813f8eee154a7e80cf8fe6df2'
$checksum64   = 'e5047a05604ec45be7d064449990f54e9e51e65eaf63eb4dc9ea3181d4bd1758'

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
