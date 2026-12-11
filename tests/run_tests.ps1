# Runs every test of this module from a clean checkout.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests/run_tests.ps1 [-Daomai path\to\daomai.exe] [-Sha256 path\to\tigr-sha256]
# -Sha256 is the folder of an installed or cloned tigr-sha256 (v0.3.0 or newer); default: ..\tigr-sha256.
param([string]$Daomai = 'daomai', [string]$Sha256 = '')
$root = Split-Path $PSScriptRoot -Parent
Set-Location $root
if ($Sha256 -eq '') { $Sha256 = Join-Path (Split-Path $root -Parent) 'tigr-sha256' }
$failed = 0
foreach ($t in 'test_kdf_vectors', 'test_crypt_string') {
    & $Daomai run --path . --path yescrypt_lib/exports --path $Sha256 "tests/$t.tg"
    if ($LASTEXITCODE -ne 0) { $failed++ }
}
if ($failed -gt 0) { Write-Host "FAILED: $failed test file(s)"; exit 1 }
Write-Host 'ALL TEST FILES PASSED'