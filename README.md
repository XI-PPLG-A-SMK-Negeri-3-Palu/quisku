# Quizku — Aplikasi Kuis Pilihan Ganda Interaktif

**[Buka Versi Web](https://xi-pplg-a-smk-negeri-3-palu.github.io/quisku/)** · **[Unduh APK (Releases)](https://github.com/XI-PPLG-A-SMK-Negeri-3-Palu/quisku/releases)** · **[Pratinjau](#pratinjau-tampilan)** · **[Fitur Utama](#fitur-utama)** · **[Struktur Folder](#struktur-folder)** · **[Cara Menjalankan](#cara-menjalankan--membangun)** · **[Pedoman Kontribusi](#pedoman-singkat-kontribusi)**

---

**Quizku** adalah aplikasi kuis pilihan ganda interaktif lintas platform (**Android** & **Web**) berbasis **Flutter** yang dikembangkan oleh **XI PPLG A — SMK Negeri 3 Palu**. Aplikasi ini dirancang untuk melatih penguasaan mata pelajaran umum dan kejuruan PPLG tingkat **SMK Kelas XI** melalui antarmuka *pink pastel* minimalis yang tenang, nyaman dibaca di layar ponsel maupun peramban (termasuk iOS Safari melalui *Add to Home Screen* / PWA), serta bebas elemen dekoratif berlebihan.

Seluruh proyek dibangun menggunakan arsitektur terpisah antara lapisan *domain* (model soal, repositori 30 soal terkurasi, dan mesin evaluator skor), *state management* (`ChangeNotifier`), dan antarmuka Material 3 dengan tipografi editorial lokal tanpa ketergantungan *package* eksternal yang berat.

---

## Pratinjau Tampilan

| Beranda | Soal & Umpan Balik Langsung | Ringkasan Skor Akhir |
| :---: | :---: | :---: |
| <img src="docs/screenshots/beranda.png" alt="Beranda Quizku" width="240" /> | <img src="docs/screenshots/kuis-umpan-balik.png" alt="Layar Soal dan Umpan Balik Quizku" width="240" /> | <img src="docs/screenshots/ringkasan-skor.png" alt="Ringkasan Skor Akhir Quizku" width="240" /> |

---

## Tujuan Pengembangan

1. **Alur Kuis Interaktif & Jujur:** Mengelola perpindahan nomor soal, penguncian opsi setelah dijawab, pencocokan jawaban secara instan, serta fitur reset menyeluruh melalui tombol **Ulangi Kuis**.
2. **Umpan Balik Edukatif Langsung:** Memberikan status **Jawaban Benar** atau **Jawaban Salah**, penanda huruf kunci jawaban yang tepat (`A`–`D`), dan pembahasan singkat agar pengguna langsung memahami konsep di balik setiap soal.
3. **Arsitektur Bersih & Mudah Diuji:** Memisahkan lapisan logika murni (`domain`), pengelolaan *state* (`state`), dan tampilan (`ui`) agar mudah dipelihara, dijelaskan alur kerjanya, serta terverifikasi dengan *unit test* dan *widget test*.
4. **Identitas Visual Sederhana & Nyaman di Ponsel:** Menghadirkan tema *pink pastel* terbatas dengan ornamen sakura geometris lembut, animasi *Shared-Axis Motion*, serta *edge-to-edge status bar* transparan yang menyatu dengan layar Android.

---

## Fitur Utama

- **30 Soal Terkurasi Tingkat SMK Kelas XI**
  - **15 Soal Mata Pelajaran Umum:** 5 Bahasa Indonesia, 5 Matematika, dan 5 Bahasa Inggris.
  - **15 Soal Kejuruan PPLG:** 5 Pemrograman Web, 5 Basis Data, dan 5 Pengembangan Aplikasi & RPL.
- **Alur Kuis Langsung & Progres Jelas** — Beranda minimalis langsung membawa pengguna ke sesi penuh 30 soal yang disusun selang-seling, lengkap dengan indikator nomor (`Soal 1 dari 30`), garis progres tipis, dan transisi horizontal antar soal.
- **Umpan Balik Langsung (*Immediate Feedback*)** — Setiap pilihan langsung dikunci, mencocokkan jawaban dengan kunci, menampilkan status Benar/Salah beserta huruf kunci jawaban yang tepat dan pembahasan singkat, diikuti tombol **Soal Berikutnya**.
- **Ringkasan Skor Akhir & Kriteria Penilaian** — Menampilkan nilai skala `0–100`, rincian **Total Soal**, **Benar**, dan **Salah**, daftar **Tinjauan Jawaban** lengkap untuk 30 nomor, serta predikat otomatis:
  - **Sangat Baik** (`85% – 100%`)
  - **Baik** (`70% – 84%`)
  - **Cukup** (`50% – 69%`)
  - **Perlu Latihan** (`< 50%`)
- **Reset Penuh (*Ulangi Kuis*)** — Mengembalikan nomor soal ke awal, mengosongkan seluruh pilihan jawaban, dan mereset skor menjadi `0` dalam satu ketukan.

---

## Stack Teknologi

- **Framework:** Flutter (Material 3)
- **Bahasa Pemrograman:** Dart (`^3.13.7`)
- **State Management:** `ChangeNotifier` & `ListenableBuilder` bawaan Flutter
- **Tipografi & Aset Lokal:** *Playfair Display* & *Plus Jakarta Sans* (`.ttf` lokal) + *CustomPainter* ornamen sakura & logo vektor SVG
- **Pengujian:** `flutter_test` (*Unit Test* & *Widget Test*)
- **Target Platform:** Android (APK Rilis + Adaptive Icon) & Web Statis (PWA via GitHub Pages)

---

## Struktur Folder

```text
quizku/
├── .github/
│   └── workflows/
│       └── deploy-web.yml              # Otomatisasi build & deploy Web ke GitHub Pages
├── android/
│   └── app/src/main/res/               # Konfigurasi Android, Adaptive Icon, & Edge-to-Edge Theme
├── assets/
│   ├── fonts/                          # Font statis Playfair Display & Plus Jakarta Sans (.ttf)
│   └── icon/
│       └── quizku_logo.svg             # Sumber logo vektor SVG Quizku (Single-Petal Q)
├── docs/
│   └── screenshots/                    # Cuplikan tampilan Beranda, Kuis, & Ringkasan Skor
├── lib/
│   ├── main.dart                       # Titik masuk aplikasi & konfigurasi status bar transparan
│   ├── app/
│   │   ├── app.dart                    # Konfigurasi root MaterialApp
│   │   └── theme/app_theme.dart        # Palet warna Pink Pastel terbatas, tipografi, & motion
│   ├── domain/
│   │   ├── data/question_repository.dart # Bank 30 soal SMK Kelas XI (Umum & PPLG)
│   │   ├── models/                     # QuizTopic, QuizQuestion, QuizSummary, & QuizGrade
│   │   └── services/quiz_evaluator.dart # Pencocokan jawaban, kalkulasi skor, & kriteria predikat
│   ├── state/
│   │   └── quiz_controller.dart        # Pengelolaan alur soal, kunci jawaban, skor, & reset
│   └── ui/
│       ├── screens/quiz_screen.dart    # Shell layar & Vertical Shared-Axis transitions
│       └── widgets/                    # Home, Question, AnswerOptionCard, Result, & SakuraBackdrop
├── test/
│   ├── domain/                         # Unit test bank soal & QuizEvaluator
│   ├── state/                          # Unit test QuizController
│   └── ui/                             # Widget test alur penuh 30 soal & reset kuis
├── web/                                # Konfigurasi Web statis, manifest PWA, favicon, & ikon
├── pubspec.yaml
└── README.md
```

---

## Cara Menjalankan & Membangun

Pastikan **Flutter SDK** (dengan Dart `^3.13.7`) sudah terpasang (tambahkan **Android SDK** jika membangun APK Android).

1. *Clone* repositori dan masuk ke direktori proyek:
   ```bash
   git clone https://github.com/XI-PPLG-A-SMK-Negeri-3-Palu/quisku.git
   cd quisku
   ```
2. Unduh dependensi proyek:
   ```bash
   flutter pub get
   ```
3. Jalankan aplikasi secara lokal:
   - **Android (emulator / perangkat):**
     ```bash
     flutter run
     ```
   - **Web (peramban Chrome):**
     ```bash
     flutter run -d chrome
     ```
4. Jalankan analisis kode dan seluruh pengujian otomatis:
   ```bash
   flutter analyze
   flutter test
   ```
5. Bangun versi *release*:
   - **Android APK:**
     ```bash
     flutter build apk --release
     ```
     File APK hasil build tersimpan di `build/app/outputs/flutter-apk/app-release.apk`. *(Opsional: untuk penandatanganan rilis resmi, sediakan `android/key.properties` dan berkas `.jks` secara lokal; keduanya otomatis diabaikan oleh `.gitignore`.)*
   - **Web Statis (GitHub Pages):**
     ```bash
     flutter build web --release --base-href "/quisku/"
     ```
     Berkas statis hasil build tersimpan di `build/web/`. Setiap pembaruan pada cabang `main` otomatis dibangun dan dipublikasikan ke **GitHub Pages** melalui `.github/workflows/deploy-web.yml`.

---

## Pedoman Singkat Kontribusi

Kontribusi dan saran pengembangan sangat terbuka mengikuti standar kolaborasi organisasi **XI PPLG A — SMK Negeri 3 Palu**:

- **Gunakan Cabang (*Branch*) Kerja:** Buat cabang terpisah untuk penambahan fitur atau perbaikan *bug* sebelum digabungkan melalui *Pull Request* ke cabang utama (`main`) sesuai alur **[GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow)**.
- **Tulis Pesan *Commit* yang Jelas:** Gunakan deskripsi *commit* yang singkat dan terstruktur mengacu pada format **[Conventional Commits](https://www.conventionalcommits.org/id/v1.0.0/)** (misalnya `feat:`, `fix:`, atau `docs:`).
- **Jaga Keamanan & Kebersihan Kode:** Pastikan kode lulus `flutter analyze` dan `flutter test`, serta jangan pernah mengunggah data sensitif maupun folder dependensi/hasil *build* (`build/`, `.dart_tool/`) dengan memanfaatkan konfigurasi **[File `.gitignore`](https://docs.github.com/en/get-started/getting-started-with-git/ignoring-files)**.

---

## Informasi & Tautan

- **Versi Web (GitHub Pages):** [xi-pplg-a-smk-negeri-3-palu.github.io/quisku](https://xi-pplg-a-smk-negeri-3-palu.github.io/quisku/)
- **Rilis APK (Android):** [github.com/XI-PPLG-A-SMK-Negeri-3-Palu/quisku/releases](https://github.com/XI-PPLG-A-SMK-Negeri-3-Palu/quisku/releases)
- **Organisasi GitHub:** [github.com/XI-PPLG-A-SMK-Negeri-3-Palu](https://github.com/XI-PPLG-A-SMK-Negeri-3-Palu)
- **Instagram Kelas:** [@xi_pplga](https://www.instagram.com/xi_pplga?jplx=ZDcwMmJ5bHJ3cmZt)
- **Institusi:** [SMK Negeri 3 Palu](https://smkn3palu.sch.id/) — Program Keahlian Pengembangan Perangkat Lunak dan Gim (PPLG)
