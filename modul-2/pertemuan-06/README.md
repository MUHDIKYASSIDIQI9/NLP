# Praktikum 6 — Representasi Teks: Bag of Words dan TF-IDF

Dataset: Spotify Review Indonesia; materi dosen: https://github.com/ashril/nlp/blob/main/modul-2/praktikum6.md

## Menjalankan di VS Code (Windows)
1. Ekstrak ZIP ke root proyek NLP (D:\Semester 5\NLP).
2. Pastikan modul-1/dataset/dataset_preprocessed.csv tersedia. Notebook juga dapat membaca modul-2/dataset/dataset_preprocessed.csv jika file disalin ke sana.
3. Buka modul-2/pertemuan-06/representasi_teks.ipynb.
4. Pilih kernel Python dari modul-1/.venv/Scripts/python.exe; gunakan environment Modul 1 yang sudah memiliki pandas, numpy, scipy, matplotlib, seaborn, dan scikit-learn.
5. Klik Run All, kemudian Ctrl+S. Jangan ubah atau timpa berkas hasil Modul 1.

## Output
Notebook mengikuti contoh dosen dengan 1.000 dokumen valid pertama dan max_features=5.000.
Folder output berisi matriks BoW/TF-IDF sparse (.npz), vocabulary, tabel statistik, perhitungan TF-IDF, similarity matrix untuk 5 dan 3 dokumen, heatmap, hasil retrieval contoh dan query Spotify, tabel perbandingan, grafik, dan ringkasan JSON.
Empat tugas analisis dan lima pertanyaan diskusi telah dikerjakan.

Hasil yang disertakan di ZIP dihitung dari dataset preprocessing Modul 1 yang tersedia sebelumnya. Jalankan ulang di laptop agar output mencerminkan environment dan file lokal. Dataset tidak disertakan ulang.
