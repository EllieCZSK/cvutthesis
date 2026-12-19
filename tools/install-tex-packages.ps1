# Installs the TeX packages listed in tex-packages.txt, for TeX Live or MiKTeX (Windows).
#
# Usage (from the project folder):
#   powershell -ExecutionPolicy Bypass -File tools\install-tex-packages.ps1
#   powershell -ExecutionPolicy Bypass -File tools\install-tex-packages.ps1 -DryRun

param([switch]$DryRun)
$ErrorActionPreference = 'Stop'

# Runs tlmgr and shows its output. tlmgr can stop ("Terminating") and still exit with 0,
# so its output is checked too.
function Invoke-Tlmgr {
    $ErrorActionPreference = 'Continue'
    $log = & tlmgr @args 2>&1 | ForEach-Object { "$_" }
    $log | Write-Host
    if ($log -match 'tlmgr itself needs to be updated') {
        Write-Host 'Update tlmgr first:  tlmgr update --self   (a run without -DryRun does it for you)'
        exit 1
    }
    return ($LASTEXITCODE -eq 0) -and -not ($log -match 'Terminating')
}

$packages = Get-Content (Join-Path $PSScriptRoot 'tex-packages.txt') -Encoding UTF8 |
    ForEach-Object { ($_ -replace '#.*$', '').Trim() } |
    Where-Object { $_ -ne '' }

if (Get-Command tlmgr -ErrorAction SilentlyContinue) {
    Write-Host "TeX Live found. Packages to check: $($packages.Count)"
    $flags = @()
    if ($DryRun) { $flags += '--dry-run' } else { $null = Invoke-Tlmgr update --self }

    # Fast path: one call; tlmgr skips packages that are already installed
    if (Invoke-Tlmgr install @flags @packages) {
        Write-Host ($(if ($DryRun) { 'Dry run finished.' } else { 'All packages installed.' }))
        exit 0
    }

    # Slow path: one by one, so a single failure does not block the rest
    Write-Warning 'Batch install reported errors; retrying one by one.'
    $failed = @()
    foreach ($p in $packages) {
        if (-not (Invoke-Tlmgr install @flags $p)) { $failed += $p }
    }
}
elseif (Get-Command miktex -ErrorAction SilentlyContinue) {
    # MiKTeX has no TeX Live collections; it also installs missing packages on
    # first use if "install missing packages on-the-fly" is enabled in MiKTeX Console.
    $packages = $packages | Where-Object { $_ -notlike 'collection-*' }
    Write-Host "MiKTeX found. Packages to check: $($packages.Count)"
    if ($DryRun) { $packages | ForEach-Object { Write-Host "would install: $_" }; exit 0 }

    & miktex packages update-package-database
    $failed = @()
    foreach ($p in $packages) {
        $out = & miktex packages install $p 2>&1 | Out-String
        if ($LASTEXITCODE -ne 0 -and $out -notmatch 'already installed') { $failed += $p }
    }
}
else {
    Write-Error 'Neither tlmgr (TeX Live) nor miktex (MiKTeX) is on PATH. Install one of them, then open a new terminal.'
    exit 1
}

if ($failed.Count -gt 0) {
    Write-Warning "Failed to install: $($failed -join ', ')"
    Write-Host 'If tlmgr says it needs to be updated, run: tlmgr update --self'
    Write-Host 'Some packages may have a different name in your distribution; search for the missing .sty file.'
    exit 1
}
Write-Host 'All packages installed.'
