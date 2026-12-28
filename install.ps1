param(
  [string]$Variant = $(if ($env:LUMON_VARIANT) { $env:LUMON_VARIANT } else { "lumon" })
)

$ErrorActionPreference = "Stop"

switch ($Variant.ToLower()) {
  "lumon"      { $File = "lumon.toml"; $Name = "lumon (MDR CRT)" }
  "mdr"        { $File = "lumon.toml"; $Name = "lumon (MDR CRT)" }
  "soft"       { $File = "lumon-soft.toml"; $Name = "lumon-soft" }
  "lumon-soft" { $File = "lumon-soft.toml"; $Name = "lumon-soft" }
  default {
    Write-Error "Unknown variant: $Variant. Use 'lumon' or 'soft'."
    exit 1
  }
}

$RepoRaw = "https://raw.githubusercontent.com/zane-castrence/lumon-starship/main"
$ConfigDir = Join-Path $HOME ".config"
$Target = Join-Path $ConfigDir "starship.toml"
$Backup = "$Target.bak"

New-Item -ItemType Directory -Force -Path $ConfigDir | Out-Null

if ((Test-Path $Target) -and -not (Test-Path $Backup)) {
  Copy-Item $Target $Backup
  Write-Host "Backed up existing config to $Backup"
}

Invoke-WebRequest -UseBasicParsing "$RepoRaw/themes/$File" -OutFile $Target
Remove-Item Env:LUMON_VARIANT -ErrorAction SilentlyContinue
Write-Host "Installed Lumon Starship ($Name) to $Target"
