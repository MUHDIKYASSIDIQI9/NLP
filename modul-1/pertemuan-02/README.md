# Praktikum 2 — Tokenization

Nama: Muh Diky Assidiqi (240306052)
Materi: https://github.com/ashril/nlp/blob/main/modul-1/praktikum2.md

## Petunjuk
1. Ekstrak paket pada root repository NLP; folder modul-1/pertemuan-02 akan berisi notebook dan output.
2. Pastikan modul-1/dataset/dataset.csv hasil Praktikum 1 tersedia (dataset Spotify).
3. Buka notebook di VS Code: `code .\modul-1\pertemuan-02\tokenization.ipynb`.
4. Pilih kernel .venv yang sama seperti Praktikum 1, klik Run All, kemudian Ctrl+S.
5. Tidak perlu instal ulang library jika environment Praktikum 1 sudah siap. spaCy tokenizer menggunakan blank('id') sehingga tidak perlu model terlatih tambahan.

## Isi paket
- tokenization.ipynb: seluruh implementasi, output, tugas analisis, diskusi, dan kesimpulan.
- output/01_perbandingan_tokenizer.csv
- output/02_distribusi_kata_token.png
- output/statistik_tokenisasi.json

## Metode dan keterbatasan
Eksperimen corpus menggunakan aturan pembersihan yang sama dengan Praktikum 1: membuang teks kosong dan menghapus duplikat teks dengan keep=first, bukan menghapus semua metadata kosong. Data mentah tidak diubah. Token NLTK mengikuti word_tokenize pada modul dosen dengan segmentasi Punkt default; metode ini perlu dievaluasi untuk bahasa Indonesia. spaCy yang dibandingkan adalah tokenizer aturan dasar Bahasa Indonesia, bukan model terlatih.

Kode telah dieksekusi berurutan dalam namespace IPython dan output tersimpan. Jalankan kembali pada kernel lokal untuk verifikasi versi library dan data di laptop. 
