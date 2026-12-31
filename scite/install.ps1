$cible = "$env:USERPROFILE\SciTEUser.properties"

if (Test-Path $cible) { Copy-Item $cible "$cible.bak" -Force }

@"
import $PSScriptRoot\SciTEUser
ext.lua.startup.script=$PSScriptRoot\autoclose.lua
"@ | Set-Content $cible

[Environment]::SetEnvironmentVariable("SciTE_HOME", $null, "User")

Write-Host "Installation terminée. Rouvrez SciTE."