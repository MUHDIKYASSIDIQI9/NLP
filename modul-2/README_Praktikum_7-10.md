# Modul 2 NLP — Praktikum 7–10
Muh Diky Assidiqi — 240306052 — Dataset Spotify Review Indonesia

Sumber materi: https://github.com/ashril/nlp/tree/main/modul-2

Ekstrak ZIP di folder utama NLP (bukan di dalam modul-2). Paket ini menambahkan
pertemuan-07 sampai pertemuan-10 tanpa mengganti Praktikum 6 atau Modul 1.

## Cara cepat
1. Pastikan Python 3.12 tersedia dengan `py -3.12 --version`. Bila belum ada,
   instal Python 3.12 berdampingan dengan Python lama (modul-1 tetap memakai venv lama).
2. Jalankan dari PowerShell di folder utama NLP:
   `powershell -ExecutionPolicy Bypass -File ".\modul-2\jalankan_modul2.ps1"`.
   Script memasang dependensi ke venv modul-2, mendaftarkan kernel dan menjalankan
   notebook 7–10 secara berurutan. Koneksi internet diperlukan.
3. Atau buka notebook di VS Code, pilih kernel "Python NLP Modul 2" dan Run All.
4. Periksa output dan ringkasan JSON setiap pertemuan. Simpan notebook yang telah
   dieksekusi sebagai bukti praktikum. Praktikum 8 memerlukan model dari Praktikum 7.
   Model MiniLM multilingual diunduh otomatis pada eksekusi pertama (sekitar 0,5 GB).

## Dataset
Notebook membaca `modul-1/dataset/dataset_preprocessed.csv` (hasil Praktikum 3)
atau salinan berkas itu di `modul-2/dataset/dataset_preprocessed.csv`.
Kolom yang diperlukan: Ulasan, Rating, processed_text. Tidak membuat salinan dataset.

| Pertemuan | Materi | Notebook |
|---|---|---|
| 07 | Word Embedding, Word2Vec, CBOW dan FastText | word_embedding.ipynb |
| 08 | Contextual Representation, MiniLM, semantic retrieval | contextual_representation.ipynb |
| 09 | RNN, LSTM, GRU, BiLSTM, klasifikasi rating | rnn_lstm_gru.ipynb |
| 10 | Sequence-to-Sequence dan Attention Mechanism | seq2seq_attention.ipynb |

P7 memakai semua dokumen tidak kosong setelah preprocessing; P8 memilih 100
dokumen awal yang valid. P9 menggunakan train 2.000, validation 500, test 500
secara stratified dan seed 42 untuk waktu komputasi laptop. Model utama 5
epoch, eksperimen LSTM 10 epoch, eksperimen dimensi hidden 64/512 masing-masing
1 epoch dibanding epoch pertama baseline 256; BiLSTM 5 epoch. P10 merupakan
simulasi perhitungan attention, bukan model yang telah dilatih. Perubahan ini
dinyatakan di notebook agar tidak disalahartikan sebagai eksperimen seluruh dataset.

Semua grafik, CSV, model yang diperlukan, dan ringkasan dihasilkan dari
eksekusi, bukan hard-coded. Hasil dapat sedikit berbeda antar mesin.
Contoh output yang disertakan berasal dari pengujian dataset hasil preprocessing;
jalankan ulang notebook di laptop untuk menyimpan bukti eksekusi sendiri.
Model dan bobot tidak dibundel agar ukuran ZIP kecil; semuanya dibuat/diunduh saat dijalankan.

Catatan pengujian: RNN/LSTM/GRU masing-masing lima epoch sudah berhasil.
Contoh output P9 pada paket ini merupakan hasil tiga model utama;
eksperimen tambahan (LSTM 10 epoch, variasi hidden dimension, BiLSTM) dan
ringkasan akhir akan dihasilkan saat notebook dijalankan lengkap.
