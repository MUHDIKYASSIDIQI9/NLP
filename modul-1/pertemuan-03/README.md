# Praktikum 3 — Text Normalization
Muh Diky Assidiqi (240306052)
Materi: https://github.com/ashril/nlp/blob/main/modul-1/praktikum3.md

## Menjalankan
1. Ekstrak ZIP di root folder NLP. Pastikan modul-1/dataset/dataset.csv (Spotify) tersedia.
2. Buka modul-1/pertemuan-03/text_normalization.ipynb dan pilih kernel .venv yang sama dengan Praktikum 1–2.
3. Klik Run All. NLTK mengunduh resource stopwords jika belum tersedia. Stemming seluruh corpus memerlukan waktu lebih lama; jangan hentikan cell saat masih berjalan. Caching digunakan supaya token yang sama tidak dihitung berulang.
4. Simpan notebook. File modul-1/dataset/dataset_preprocessed.csv dapat dibuat ulang oleh notebook. Data asli tidak ditimpa.

## Isi
- Notebook dan output yang diperoleh dari pengujian Sastrawi.
- Dataset preprocessed (Ulasan, clean_text, processed_text, Rating).
- Tabel eksperimen 20 data, grafik tahapan, dan statistik JSON.
- Jawaban enam pertanyaan analisis dan lima pertanyaan diskusi.

## Keputusan preprocessing
Corpus = teks tidak kosong dan unik persis dari Praktikum 1–2. Punctuation diganti spasi agar kata tidak tergabung; simbol dan emoji dihapus untuk eksperimen representasi kata, data mentah tetap dipertahankan. Kamus slang kecil diterapkan sebelum stopword removal; negasi penting tidak dibuang. Kolom Rating ikut disimpan untuk modul berikutnya. Teks yang menjadi kosong tetap dicatat untuk diaudit sebelum pemodelan. Sastrawi dijalankan pada seluruh corpus, bukan mengganti stemming dengan tabel buatan.

Notebook telah diuji secara berurutan melalui IPython. Jalankan kembali di kernel lokal untuk verifikasi.

Lookup kamus Sastrawi 1.0.1 dioptimalkan dari pencarian list menjadi set dengan isi yang sama, tanpa mengubah aturan stemming.
