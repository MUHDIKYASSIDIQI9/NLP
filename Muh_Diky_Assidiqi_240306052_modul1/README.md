# Tugas Akhir Modul 1 — Text Processing Pipeline
**Muh Diky Assidiqi — 240306052**  
Program Studi Teknologi Informasi, UIN Mataram

## Acuan
- Materi Modul 1: https://github.com/ashril/nlp/tree/main/modul-1
- Ketentuan tugas akhir: https://github.com/ashril/nlp/blob/main/modul-1/praktikum5.md (bagian I–M)

## Dataset
Spotify Reviews Indonesia Google Play Store, sumber Kaggle: https://www.kaggle.com/datasets/pandaa12/spotify-reviews-indonesia-google-play-store.
Salinan Excel sumber: https://github.com/MUHDIKYASSIDIQI9/NLP/blob/main/spotifyreview.xlsx.
`dataset/dataset.csv` adalah hasil konversi sheet pertama Excel tersebut, bukan data sintetis. Kolom teks: Ulasan; label ordinal: Rating. Dataset mentah dipertahankan, preprocessing ditulis ke output terpisah. Bila dataset tidak disertakan di GitHub, unduh file sumber dan konversi sheet pertama menggunakan pandas (read_excel, to_csv index=False, encoding='utf-8') ke dataset/dataset.csv.

## Cara menjalankan (Windows / VS Code)
1. Ekstrak ZIP pada root repository NLP (`D:\Semester 5\NLP`). Folder pengumpulan berdiri sendiri dan tidak menimpa folder praktikum.
2. Buka `Muh_Diky_Assidiqi_240306052_modul1/modul1_final.ipynb`.
3. Pilih kernel Python dari `modul-1/.venv/Scripts/python.exe` yang digunakan pada Praktikum 1–5.
4. Klik Run All dari cell pertama, tunggu semua cell selesai, lalu Ctrl+S. Stemming seluruh corpus dapat memerlukan waktu beberapa menit tergantung komputer.
5. Pastikan pesan akhir "SELURUH TAHAP MODUL 1 SELESAI." terlihat.

Library: pandas, numpy, matplotlib, nltk, Sastrawi, spaCy, IPython, model id_core_news_sm 0.6.1 dari https://huggingface.co/firqaaa/id_core_web_sm (mode nonkomersial). Sumber daya NLTK punkt_tab dan stopwords digunakan; jika belum tersedia notebook mencoba mengunduhnya. Semua telah digunakan dalam praktikum sebelumnya. Jangan gunakan kernel Python lain.

## Isi sesuai format pengumpulan dosen
- modul1_final.ipynb — 15 bagian, output terlihat, analisis dan kesimpulan, 12 jawaban pertanyaan refleksi;
- dataset/dataset.csv — data asli;
- output/dataset_preprocessed.csv — hasil cleaning, normalisasi, stopword dan stemming;
- output/ — statistik JSON, top 20 n-gram, tabel probabilitas, prediksi, perplexity, POS/dependency, empat grafik PNG, dan diagram dependensi;
- README.md.

## Metode dan batasan
Deduplikasi teks mempertahankan kemunculan pertama; konflik rating dilaporkan karena deduplikasi corpus tidak otomatis cocok untuk klasifikasi. Segmentasi NLTK menggunakan Punkt default. Negasi dipertahankan; punctuation/emoji dikeluarkan dari representasi kata tetapi tidak dari data asli. POS/parsing diterapkan pada 10 kalimat asli yang dipilih deterministik. N-gram corpus gabungan dihitung mengikuti dosen; model utama memakai n-gram dalam satu ulasan agar tidak menyambung ulasan berbeda. Laplace menggunakan satu kategori UNK; perplexity dihitung dari probabilitas sequence lengkap, pada kalimat uji ilustratif bukan evaluasi held-out. Tidak ada klaim akurasi sentimen atau generalisasi neural model.

## Verifikasi
25 cell kode dieksekusi berurutan di IPython (Python 3.12, spaCy 3.8.21, model 0.6.1); seluruh cell selesai. Data preprocessed identik dengan output Praktikum 3 yang sebelumnya dibuat. Jalankan Run All di kernel Windows kamu untuk memverifikasi lingkungan lokal.
