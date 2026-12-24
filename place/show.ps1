# Shows a new aquarium on the profile at once: show.ps1 -Image aquarium.svg
# GitHub and browsers keep an image for minutes, so it gets a new name each time it changes.
# Only for the robot: it throws away local changes.
param([Parameter(Mandatory)][string]$Image)
$ErrorActionPreference = 'Stop'
if (-not $env:GITHUB_ACTIONS) { throw 'Only for the robot' }
$svg = (Resolve-Path $Image).Path
$name = "fish.$((Get-FileHash $svg -Algorithm SHA256).Hash.Substring(0, 8).ToLower()).svg"
Set-Location (Split-Path $PSScriptRoot)
git config user.name 'github-actions[bot]'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'

# The pixel wall may write at the same time: start again from its version
foreach ($try in 1..5) {
    git fetch -q origin main
    if ($LASTEXITCODE -ne 0) { throw 'Could not read main' }
    git reset -q --hard FETCH_HEAD
    if (Test-Path "assets/$name") { 'The aquarium did not change'; return }
    Get-ChildItem assets -Filter 'fish.*.svg' | Remove-Item
    Copy-Item $svg "assets/$name"
    $readme = Join-Path (Get-Location) 'README.md'
    $old = [IO.File]::ReadAllText($readme)
    $new = $old -replace 'https://raw\.githubusercontent\.com/[\w/-]+/banner/aquarium\.svg|assets/fish\.\w+\.svg', "assets/$name"
    if ($new -eq $old) { throw 'The aquarium is not in the README' }
    [IO.File]::WriteAllText($readme, $new, (New-Object Text.UTF8Encoding $false))
    git add -A assets README.md
    git commit -q -m 'Update the aquarium'
    git push -q origin HEAD:main
    if ($LASTEXITCODE -eq 0) { "Now on the profile: $name"; return }
    Start-Sleep 2
}
throw 'Could not push the aquarium'
