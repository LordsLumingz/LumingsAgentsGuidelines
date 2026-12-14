$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

$targets = @(
    @{ Src = 'GEMINI.md'; Dst = Join-Path $env:USERPROFILE '.gemini\GEMINI.md' },
    @{ Src = 'CLAUDE.md'; Dst = Join-Path $env:USERPROFILE '.claude\CLAUDE.md' },
    @{ Src = 'AGENTS.md'; Dst = Join-Path $env:USERPROFILE '.codex\AGENTS.md' }
)

$optionalDirs = @(
    @{ Dir = (Join-Path $env:USERPROFILE '.gemini\antigravity'); Src = 'GEMINI.md'; Name = 'gemini.md' },
    @{ Dir = (Join-Path $env:USERPROFILE '.hermes'); Src = 'AGENTS.md'; Name = 'AGENTS.md' },
    @{ Dir = (Join-Path $env:USERPROFILE '.config\opencode'); Src = 'AGENTS.md'; Name = 'AGENTS.md' },
    @{ Dir = (Join-Path $env:USERPROFILE '.agents'); Src = 'AGENTS.md'; Name = 'AGENTS.md' }
)

foreach ($opt in $optionalDirs) {
    if (Test-Path $opt.Dir) {
        $targets += @{ Src = $opt.Src; Dst = Join-Path $opt.Dir $opt.Name }
    }
}

foreach ($t in $targets) {
    $dstDir = Split-Path -Parent $t.Dst
    New-Item -ItemType Directory -Force $dstDir | Out-Null
    Copy-Item (Join-Path $root $t.Src) $t.Dst -Force
    Write-Host "Installed $($t.Src) -> $($t.Dst)"
}
