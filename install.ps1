$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

$targets = @(
    @{ Src = 'GEMINI.md'; Dst = Join-Path $env:USERPROFILE '.gemini\GEMINI.md' },
    @{ Src = 'CLAUDE.md'; Dst = Join-Path $env:USERPROFILE '.claude\CLAUDE.md' },
    @{ Src = 'AGENTS.md'; Dst = Join-Path $env:USERPROFILE '.codex\AGENTS.md' }
)

$agyDir = Join-Path $env:USERPROFILE '.gemini\antigravity'
if (Test-Path $agyDir) {
    $targets += @{ Src = 'GEMINI.md'; Dst = Join-Path $agyDir 'gemini.md' }
}

foreach ($t in $targets) {
    $dstDir = Split-Path -Parent $t.Dst
    New-Item -ItemType Directory -Force $dstDir | Out-Null
    Copy-Item (Join-Path $root $t.Src) $t.Dst -Force
    Write-Host "Installed $($t.Src) -> $($t.Dst)"
}
