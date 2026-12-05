# Jalankan audit manifes dengan Python lingkungan proyek (.venv).
$ErrorActionPreference = 'Stop'
$projectRoot = Resolve-Path (Join-Path $PSScriptRoot '..\..')
$learningPython = Join-Path $projectRoot '.venv\Scripts\python.exe'
$learningScript = Join-Path $PSScriptRoot '..\audit_manifests.py'

if (-not (Test-Path -LiteralPath $learningPython -PathType Leaf)) {
    throw 'Python .venv proyek tidak ditemukan. Siapkan lingkungan dengan requirements.txt terlebih dahulu.'
}

& $learningPython -B $learningScript
if ($LASTEXITCODE -ne 0) {
    Write-Host 'Audit menemukan masalah yang harus diperiksa. Jangan menghapus atau mengubah data sebelum penyebabnya jelas.'
    exit $LASTEXITCODE
}