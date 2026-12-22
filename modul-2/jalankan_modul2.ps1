# Jalankan dari Windows PowerShell. Tidak mengubah virtualenv Modul 1.
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$python = Join-Path $PSScriptRoot '.venv\Scripts\python.exe'
function CheckExit([string]$Message) {
    if ($LASTEXITCODE -ne 0) { throw $Message }
}
if (-not (Test-Path -LiteralPath $python)) {
    py -3.12 --version
    CheckExit 'Python 3.12 belum tersedia. Instal Python 3.12 terlebih dahulu.'
    py -3.12 -m venv .venv
    CheckExit 'Gagal membuat virtual environment Modul 2.'
}
& $python -m pip install --upgrade pip
CheckExit 'Gagal upgrade pip.'
& $python -m pip install torch==2.9.1 --index-url https://download.pytorch.org/whl/cpu
CheckExit 'Gagal memasang PyTorch CPU.'
& $python -m pip install -r requirements_modul2.txt
CheckExit 'Gagal memasang library.'
& $python -m ipykernel install --user --name nlp-modul2 --display-name 'Python NLP Modul 2'
CheckExit 'Gagal mendaftarkan kernel.'
$items = @(
    'pertemuan-07\word_embedding.ipynb',
    'pertemuan-08\contextual_representation.ipynb',
    'pertemuan-09\rnn_lstm_gru.ipynb',
    'pertemuan-10\seq2seq_attention.ipynb'
)
foreach ($nb in $items) {
    Write-Host "Menjalankan $nb ..." -ForegroundColor Cyan
    & $python -m nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=-1 --ExecutePreprocessor.kernel_name=nlp-modul2 $nb
    CheckExit "Gagal menjalankan $nb. Periksa pesan error sebelum melanjutkan."
}
Write-Host 'Praktikum 7-10 selesai. Periksa output setiap pertemuan.' -ForegroundColor Green
