# Builds the release and puts the plugin's folder and its zip into target\release\dist:
#   dist\7zip\7zip.spl + lang\ + CHANGELOG.md          (copy it into the plugins folder next to rustysalamander.exe)
#   dist\7zip-<version>-api<interface>.zip              (the release asset the program installs and updates from)
# Usage: .\package.ps1
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. .\env.ps1
cargo build --release
if ($LASTEXITCODE -ne 0) { throw "build failed" }
$version = (Select-String -Path Cargo.toml -Pattern '^version = "(.+)"').Matches[0].Groups[1].Value
$dist = "target\release\dist"
if (Test-Path $dist) { Remove-Item -Recurse -Force $dist }
$plugin = "$dist\7zip"
New-Item -ItemType Directory -Force "$plugin\lang" | Out-Null
Copy-Item target\release\sal_plugin_7zip.dll "$plugin\7zip.spl"
Copy-Item lang\*.toml "$plugin\lang\"
# the program shows the changelog of the plugin's folder
Copy-Item CHANGELOG.md $plugin

# 7z.dll, 7-Zip's archive library, built from the source in third_party the
# first time (MinGW's mingw32-make), with 7-Zip's license next to it
$bundle = "third_party\7zip-26.05\CPP\7zip\Bundles\Format7zF"
if (-not (Test-Path "$bundle\_o\7z.dll")) {
    Push-Location $bundle
    mingw32-make -f makefile.gcc "-j$env:NUMBER_OF_PROCESSORS" CC=gcc CXX=g++ "CFLAGS_WARN_WALL=-Wall -Wextra"
    $ok = $LASTEXITCODE -eq 0
    Pop-Location
    if (-not $ok) { throw "7z.dll: mingw32-make failed" }
}
Copy-Item "$bundle\_o\7z.dll" $plugin
Copy-Item third_party\7zip-26.05\DOC\License.txt, third_party\7zip-26.05\DOC\unRarLicense.txt $plugin

# the plugin interface it is built for, from the program's sal-plugin-api
$api = cargo metadata --format-version 1 | ConvertFrom-Json | ForEach-Object { $_.packages } | Where-Object { $_.name -eq "sal-plugin-api" } | Select-Object -First 1
$abi = Join-Path (Split-Path $api.manifest_path) "src\abi.rs"
$interface = (Select-String -Path $abi -Pattern 'pub const VERSION: u32 = (\d+)').Matches[0].Groups[1].Value
Compress-Archive -Path $plugin -DestinationPath "$dist\7zip-$version-api$interface.zip"
Get-ChildItem -Recurse $dist | Where-Object { -not $_.PSIsContainer } | ForEach-Object { "{0,10:N0}  {1}" -f $_.Length, $_.FullName.Substring((Resolve-Path $dist).Path.Length + 1) }
