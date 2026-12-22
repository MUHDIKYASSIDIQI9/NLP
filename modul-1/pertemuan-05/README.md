# Praktikum 5 — N-Gram dan Language Model
Dataset: Spotify Review Indonesia. Materi: https://github.com/ashril/nlp/blob/main/modul-1/praktikum5.md

1. Pastikan hasil Praktikum 3 ada di modul-1/dataset/dataset_preprocessed.csv.
2. Buka ngram_language_model.ipynb dengan VS Code.
3. Pilih kernel Python dari modul-1/.venv/Scripts/python.exe.
4. Klik Run All dan simpan notebook (Ctrl+S).

Library: pandas, nltk, matplotlib, ipython. Tidak perlu mengunduh corpus NLTK untuk praktikum ini.
Folder output berisi tabel CSV, ringkasan JSON dan grafik PNG.
Contoh dosen menghitung n-gram pada corpus gabungan; notebook juga menghitung n-gram per ulasan dan menggunakan versi per ulasan sebagai model utama. Perplexity memakai probabilitas sequence utuh, tanpa evaluasi held-out. Praktikum ini bukan tugas akhir Modul 1; modul1_final.ipynb akan dibuat terpisah.
