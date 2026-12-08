# Quizku — Aplikasi Kuis Pilihan Ganda Interaktif

**Quizku** adalah aplikasi kuis pilihan ganda interaktif berbasis **Flutter** untuk tingkat **SMK Kelas XI** dengan tema **Pink Pastel Sakura Minimalis** (permukaan solid bersih, palet warna terbatas, tipografi *Playfair Display* & *Plus Jakarta Sans*, ornamen bunga sakura geometris halus, dan animasi *Shared-Axis Motion*).

---

## Fitur Utama

- **Beranda Minimalis & Fokus:** Menampilkan identitas tipografi **Quizku**, deskripsi ringkas, 3 ringkasan ber-ikon Material bawaan Flutter, siluet sakura sederhana, dan satu tombol **Mulai Kuis**.
- **30 Soal Tingkat SMK Kelas XI:**
  - **15 Soal Mata Pelajaran Umum:** 5 Bahasa Indonesia, 5 Matematika, 5 Bahasa Inggris.
  - **15 Soal Kejuruan PPLG:** 5 Pemrograman Web, 5 Basis Data, 5 Pengembangan Aplikasi & RPL.
- **Umpan Balik Langsung (*Immediate Feedback*):** Begitu opsi dipilih, jawaban dikunci dan langsung menampilkan status **Jawaban Benar** atau **Jawaban Salah**, kunci jawaban tepat bila keliru, serta pembahasan singkat.
- **Animasi *Shared-Axis Motion* Standar:** Transisi vertikal halus saat berpindah babak (*Beranda ↔ Kuis ↔ Ringkasan Skor Akhir*) dan transisi horizontal kanan-ke-kiri saat berpindah antar soal.
- **Ringkasan Skor Akhir & Kriteria Penilaian:** Menampilkan skor skala `0–100`, rincian Total/Benar/Salah, tinjauan jawaban lengkap 30 nomor, serta tombol **Ulangi Kuis** yang mereset soal dan skor ke awal.

---

## Cara Menjalankan & Menguji

```powershell
cd d:\Coding\Project\App-Project\quizku
D:\Coding\Tools\flutter\bin\flutter.bat analyze
D:\Coding\Tools\flutter\bin\flutter.bat test
D:\Coding\Tools\flutter\bin\flutter.bat run -d chrome
```
