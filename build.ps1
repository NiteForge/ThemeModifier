param([switch]$Pack, [switch]$Install)
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$csproj = Join-Path $root "source\ThemeModifier.csproj"
$outDir = Join-Path $root "source\bin\Release"
$fwRef = "$env:USERPROFILE\.nuget\packages\microsoft.netframework.referenceassemblies.net462\1.0.3\build\.NETFramework\v4.6.2"

Write-Host "Building ThemeModifier Reforged (Release)..."
if (Test-Path $fwRef) {
    dotnet build $csproj -c Release -p:FrameworkPathOverride="$fwRef" --nologo
} else {
    dotnet build $csproj -c Release --nologo
}
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Get-ChildItem -Path $outDir -Filter "Playnite*.dll" -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem -Path $outDir -Filter "*.pdb" -ErrorAction SilentlyContinue | Remove-Item -Force

$extId = "playnite-thememodifier-plugin"
$dest = Join-Path $env:APPDATA "Playnite\Extensions\$extId"
if ($Install -or (Test-Path $dest)) {
    $pn = Get-Process -Name "Playnite.DesktopApp" -ErrorAction SilentlyContinue
    if ($pn) { $pn | Stop-Process -Force; Start-Sleep -Seconds 2 }
    New-Item -ItemType Directory -Path $dest -Force | Out-Null
    Copy-Item -Path "$outDir\*" -Destination $dest -Recurse -Force
    Write-Host "Installed ThemeModifier Reforged to $dest"
}

if ($Pack) {
    $ver = (Select-String -Path (Join-Path $root "source\extension.yaml") -Pattern '^Version:\s*(.+)$').Matches[0].Groups[1].Value.Trim() -replace '\.', '_'
    $distDir = Join-Path $root "dist"
    New-Item -ItemType Directory -Path $distDir -Force | Out-Null
    $zipPath = Join-Path $distDir "${extId}_${ver}.zip"
    $pextPath = Join-Path $distDir "${extId}_${ver}.pext"
    if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
    if (Test-Path $pextPath) { Remove-Item $pextPath -Force }
    Compress-Archive -Path "$outDir\*" -DestinationPath $zipPath -Force
    Move-Item -LiteralPath $zipPath -Destination $pextPath -Force
    Write-Host "Packed .pext: $pextPath"
}
