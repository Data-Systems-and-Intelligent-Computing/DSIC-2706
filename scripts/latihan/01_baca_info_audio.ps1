# Jalankan latihan 01 dengan Python lingkungan proyek (.venv).
$ErrorActionPreference = 'Stop'
$projectRoot = Resolve-Path (Join-Path $PSScriptRoot '..\..')
$learningPython = Join-Path $projectRoot '.venv\Scripts\python.exe'
$learningScript = Join-Path $PSScriptRoot '01_baca_info_audio.py'

if (-not (Test-Path -LiteralPath $learningPython -PathType Leaf)) {
    throw 'Python .venv proyek tidak ditemukan. Siapkan lingkungan dengan requirements.txt terlebih dahulu.'
}

& $learningPython -B $learningScript
if ($LASTEXITCODE -ne 0) {
    throw 'Pembacaan audio belum berhasil. Periksa keluaran terminal di atas.'
}