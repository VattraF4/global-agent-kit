$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$kit = Join-Path $root 'kit'
$fail = @()

# Every kit-relative path named in README/SETUP must exist
$docs = Get-Content (Join-Path $root 'README.md'), (Join-Path $root 'SETUP.md') -Raw
$paths = [regex]::Matches($docs -join "`n", '`((?:\.agents/|adapters/)[A-Za-z0-9_./-]+\.(?:md|mdc))`') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
foreach ($p in $paths) {
    if (-not (Test-Path (Join-Path $kit $p))) { $fail += "Missing file referenced in docs: $p" }
}

# Forbidden project-specific or secret-looking strings
$forbidden = 'orbitpa', 'TraCode', 'Khmer', 'delivery[- ]note', 'ghp_[A-Za-z0-9]{20,}', 'BEGIN (RSA|OPENSSH) PRIVATE KEY'
$files = Get-ChildItem $kit -Recurse -File
foreach ($f in $files) {
    $text = Get-Content $f.FullName -Raw
    foreach ($pat in $forbidden) {
        if ($text -match $pat) { $fail += "Forbidden pattern '$pat' in $($f.FullName.Substring($root.Length + 1))" }
    }
}

# Size budgets
foreach ($f in $files) {
    $lines = (Get-Content $f.FullName).Count
    $limit = if ($f.Name -eq 'AGENTS.md' -and $f.Directory.Name -eq 'kit') { 70 } else { 80 }
    if ($lines -gt $limit) { $fail += "$($f.Name) has $lines lines (limit $limit)" }
}

if ($fail) { $fail | ForEach-Object { Write-Error $_ -ErrorAction Continue }; exit 1 }
$tokens = [int](($files | Measure-Object Length -Sum).Sum / 4)
"OK: $($files.Count) files, about $tokens tokens in total"
