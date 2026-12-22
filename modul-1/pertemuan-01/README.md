# Praktikum 1 — Eksplorasi Corpus (Spotify)
Muh Diky Assidiqi — 240306052

Materi: https://github.com/ashril/nlp/blob/main/modul-1/praktikum1.md
Dataset: https://www.kaggle.com/datasets/pandaa12/spotify-reviews-indonesia-google-play-store

## Cara menggunakan di Windows (VS Code)
1. Jika repository NLP sudah tersedia di laptop, buka folder tersebut di VS Code. Jika belum, clone `https://github.com/MUHDIKYASSIDIQI9/NLP.git` ke folder baru.
2. Ekstrak paket ini sehingga folder `modul-1/pertemuan-01` masuk ke repository NLP. Jangan menimpa notebook lama yang menggunakan TripAdvisor.
3. Pastikan file asli `spotifyreview.xlsx` tetap berada pada root repo. Notebook akan membuat `modul-1/dataset/dataset.csv` secara otomatis jika belum tersedia. Jika sudah ada CSV dari dataset lain, pindahkan CSV tersebut ke lokasi cadangan sebelum menjalankan notebook.
4. Buka terminal PowerShell VS Code di root repo. Jalankan:
   ```powershell
   cd modul-1
   if (-not (Test-Path .venv)) { python -m venv .venv }
   .\.venv\Scripts\python.exe -m pip install pandas numpy matplotlib seaborn nltk spacy Sastrawi scikit-learn jupyter openpyxl ipykernel
   .\.venv\Scripts\python.exe -c "import pandas,numpy,matplotlib,nltk,spacy,Sastrawi,sklearn,openpyxl; print('Environment NLP siap digunakan.')"
   ```
   Pemanggilan Python langsung dari .venv tidak memerlukan aktivasi PowerShell.
5. Buka pertemuan-01/eksplorasi_corpus.ipynb; klik Select Kernel dan pilih Python (.venv).
6. Klik Run All dari atas; simpan notebook dengan output.

## Isi
- Notebook: kode, output, 13 jawaban tugas analisis, 5 jawaban pertanyaan diskusi, dan kesimpulan.
- output: dua grafik PNG, statistik JSON, distribusi rating CSV.

## Catatan verifikasi
Seluruh 13 cell kode telah dieksekusi berurutan dalam namespace IPython dan hasilnya disimpan pada notebook. Kernel Jupyter terpisah tidak dapat dibuka di lingkungan pengujian, sehingga Run All di VS Code pengguna masih diperlukan untuk validasi kernel lokal. Statistik kalimat menggunakan sent_tokenize default dari NLTK sesuai contoh dosen (estimasi untuk bahasa Indonesia). Duplikasi dihapus berdasarkan teks identik khusus untuk eksplorasi corpus; data asli tidak diubah. Dataset Excel dan CSV tidak diduplikasi dalam paket karena file Excel asli sudah ada di repository.
