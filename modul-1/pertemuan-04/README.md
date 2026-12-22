# Praktikum 4 — Linguistic Processing
Muh Diky Assidiqi (240306052)
Materi: https://github.com/ashril/nlp/blob/main/modul-1/praktikum4.md

## Model
Gunakan model Bahasa Indonesia id_core_news_sm 0.6.1 dari firqaaa/id_core_web_sm (model ini memiliki komponen morphologizer, lemmatizer, dan parser). Sumber model https://huggingface.co/firqaaa/id_core_web_sm. Lisensi paket CC BY-NC-SA 4.0, penggunaan riset/nonkomersial. Model tidak disalin ke ZIP; unduh dari sumbernya. Diuji pada spaCy 3.8.21 dan Python 3.12.

## Langkah Windows
Ekstrak paket pada folder NLP, pastikan dataset_preprocessed.csv hasil pertemuan 3 tersedia. Di PowerShell pada root folder NLP:
```powershell
$model = "$env:TEMP\id_core_news_sm-0.6.1-py3-none-any.whl"
Invoke-WebRequest -Uri "https://huggingface.co/firqaaa/id_core_web_sm/resolve/08df20e6c023e844d960e07edc9188d1cffe5860/id_core_news_sm-any-py3-none-any.whl?download=true" -OutFile $model
.\modul-1\.venv\Scripts\python.exe -m pip install $model
.\modul-1\.venv\Scripts\python.exe -c "import spacy; nlp=spacy.load('id_core_news_sm'); print(spacy.__version__,nlp.meta['version'],nlp.pipe_names)"
code .\modul-1\pertemuan-04\linguistic_processing.ipynb
```
Pip dapat memperbarui spaCy dalam seri 3.8 karena paket meminta >=3.8.18,<3.9.0. Jangan paksa instalasi jika terjadi konflik dependensi. Pilih kernel .venv, restart kernel setelah pemasangan, lalu Run All dan Ctrl+S.

## Hasil
Notebook beserta tabel detail dan ringkas 10 kalimat, 10 diagram SVG, diagram formal, HTML gabungan, statistik serta tujuh jawaban diskusi. Tabel memuat catatan peninjauan manual indikasi kesalahan; bukan anotasi gold. Kolom Ulasan asli dipilih dari dataset preprocessed karena stemming dan stopword removal dapat merusak struktur sintaksis. Notebook menggunakan sampel 10 kalimat deterministik sebagaimana analisis manual. Seluruh 8 cell kode dieksekusi berurutan di IPython; validasi lagi melalui Jupyter lokal.
