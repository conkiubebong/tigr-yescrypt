# Runs every test of this module from a clean checkout.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests/run_tests.ps1 [-Daomai path\to\daomai.exe] [-Sha256 path\to\tigr_sha256]
# -Sha256 is the folder of an installed or cloned tigr_sha256 (v0.3.0 or newer); default: ..\tigr_sha256.
param([string]$Daomai = 'daomai', [string]$Sha256 = '')
$root = Split-Path $PSScriptRoot -Parent
Set-Location $root
if ($Sha256 -eq '') { $Sha256 = Join-Path (Split-Path $root -Parent) 'tigr_sha256' }
$failed = 0
# Built natively: `daomai run` takes many minutes on test_crypt_string. The tests read
# tests/vectors relative to the repository root, the current directory here.
$out = Join-Path ([IO.Path]::GetTempPath()) ('tigr_yescrypt-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $out | Out-Null
foreach ($t in 'test_kdf_vectors', 'test_crypt_string') {
    $exe = Join-Path $out "$t.exe"
    & $Daomai build "tests/$t.tg" --release --path . --path $Sha256 -o $exe
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $t (build)"; $failed++; continue }
    & $exe
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $t (exit $LASTEXITCODE)"; $failed++ }
}
Remove-Item -Recurse -Force $out
if ($failed -gt 0) { Write-Host "FAILED: $failed test file(s)"; exit 1 }
Write-Host 'ALL TEST FILES PASSED'
exit 0