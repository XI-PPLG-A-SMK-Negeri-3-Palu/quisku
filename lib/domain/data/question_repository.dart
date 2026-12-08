import '../models/quiz_question.dart';
import '../models/quiz_topic.dart';

class QuestionRepository {
  const QuestionRepository._();

  // 5 Soal Bahasa Indonesia — SMK Kelas XI
  static const List<QuizQuestion> _indonesianQuestions = <QuizQuestion>[
    QuizQuestion(
      id: 'bindo-1',
      topic: QuizTopic.indonesian,
      prompt:
          'Ciri kebahasaan yang paling dominan digunakan pada bagian langkah-langkah dalam teks prosedur adalah...',
      options: <String>[
        'Kalimat tanya retoris dan majas hiperbola',
        'Kalimat imperatif (perintah) dan konjungsi kronologis',
        'Kalimat sindiran dan ungkapan perasaan',
        'Kalimat definisi dan kutipan dialog tokoh',
      ],
      correctIndex: 1,
      explanation:
          'Teks prosedur memandu pembaca melakukan tindakan secara runtut melalui kata kerja imperatif (mis. "tekan", "masukkan") dan penanda urutan waktu.',
    ),
    QuizQuestion(
      id: 'bindo-2',
      topic: QuizTopic.indonesian,
      prompt:
          'Bagian dalam struktur teks eksplanasi yang memaparkan rangkaian proses terjadinya suatu fenomena secara sebab-akibat disebut...',
      options: <String>[
        'Identifikasi fenomena',
        'Deretan penjelas',
        'Ulasan penutup',
        'Abstraksi awal',
      ],
      correctIndex: 1,
      explanation:
          'Deretan penjelas menguraikan tahapan atau hubungan sebab-akibat mengenai bagaimana dan mengapa suatu fenomena alam atau sosial terjadi.',
    ),
    QuizQuestion(
      id: 'bindo-3',
      topic: QuizTopic.indonesian,
      prompt:
          'Kalimat "Para peserta kegiatan sekalian diharap segera memasuki aula" tidak efektif karena mengandung kesalahan...',
      options: <String>[
        'Salah penempatan subjek',
        'Penggunaan kata tidak baku',
        'Pleonasme atau pemborosan makna jamak',
        'Ketidaklengkapan predikat',
      ],
      correctIndex: 2,
      explanation:
          'Kata "para" dan "sekalian" sama-sama menyatakan jamak sehingga cukup memakai salah satu agar kalimat menjadi hemat dan efektif.',
    ),
    QuizQuestion(
      id: 'bindo-4',
      topic: QuizTopic.indonesian,
      prompt:
          'Dalam penyusunan proposal kegiatan sekolah, bagian yang menjelaskan alasan serta urgensi mengapa kegiatan perlu dilaksanakan adalah...',
      options: <String>[
        'Susunan panitia',
        'Anggaran biaya',
        'Latar belakang',
        'Jadwal pelaksanaan',
      ],
      correctIndex: 2,
      explanation:
          'Latar belakang memuat dasar pemikiran, situasi faktual, dan urgensi yang melandasi pengajuan suatu proposal kegiatan.',
    ),
    QuizQuestion(
      id: 'bindo-5',
      topic: QuizTopic.indonesian,
      prompt:
          'Konjungsi antarkalimat yang tepat untuk menyatakan hubungan pertentangan dalam karya ilmiah adalah...',
      options: <String>[
        'Oleh karena itu,',
        'Selain itu,',
        'Akan tetapi,',
        'Dengan demikian,',
      ],
      correctIndex: 2,
      explanation:
          '"Akan tetapi," menyatakan pertentangan terhadap gagasan pada kalimat sebelumnya dan ditulis diikuti tanda koma.',
    ),
  ];

  // 5 Soal Matematika — SMK Kelas XI
  static const List<QuizQuestion> _mathQuestions = <QuizQuestion>[
    QuizQuestion(
      id: 'mat-1',
      topic: QuizTopic.mathematics,
      prompt:
          'Diketahui fungsi f(x) = 2x + 1 dan g(x) = x - 3. Nilai fungsi komposisi (f ∘ g)(4) adalah...',
      options: <String>['3', '5', '6', '9'],
      correctIndex: 0,
      explanation:
          'Hitung g(4) = 4 - 3 = 1 terlebih dahulu, lalu substitusikan ke f(1) = 2(1) + 1 = 3.',
    ),
    QuizQuestion(
      id: 'mat-2',
      topic: QuizTopic.mathematics,
      prompt:
          'Diketahui matriks A berordo 2×2 dengan baris pertama [4, 2] dan baris kedua [3, 5]. Nilai determinan matriks A adalah...',
      options: <String>['10', '14', '20', '26'],
      correctIndex: 1,
      explanation:
          'Determinan matriks 2×2 dihitung dengan rumus ad - bc = (4 × 5) - (2 × 3) = 20 - 6 = 14.',
    ),
    QuizQuestion(
      id: 'mat-3',
      topic: QuizTopic.mathematics,
      prompt:
          'Rata-rata nilai ujian 4 siswa adalah 75. Setelah nilai 1 siswa baru ditambahkan, rata-ratanya menjadi 78. Nilai siswa baru tersebut adalah...',
      options: <String>['84', '88', '90', '92'],
      correctIndex: 2,
      explanation:
          'Jumlah nilai 4 siswa = 4 × 75 = 300; jumlah nilai 5 siswa = 5 × 78 = 390. Maka nilai siswa baru = 390 - 300 = 90.',
    ),
    QuizQuestion(
      id: 'mat-4',
      topic: QuizTopic.mathematics,
      prompt:
          'Diketahui barisan aritmetika dengan suku pertama a = 4 dan beda b = 3. Nilai suku ke-10 (U10) barisan tersebut adalah...',
      options: <String>['28', '31', '34', '37'],
      correctIndex: 1,
      explanation:
          'Rumus suku ke-n adalah Un = a + (n - 1)b, sehingga U10 = 4 + (10 - 1) × 3 = 4 + 27 = 31.',
    ),
    QuizQuestion(
      id: 'mat-5',
      topic: QuizTopic.mathematics,
      prompt:
          'Dari 5 calon pengurus kelas, akan dipilih 2 orang untuk menjadi perwakilan rapat tanpa memperhatikan urutan. Banyak cara pemilihannya adalah...',
      options: <String>['10 cara', '15 cara', '20 cara', '25 cara'],
      correctIndex: 0,
      explanation:
          'Karena urutan tidak diperhatikan, gunakan kombinasi C(5, 2) = 5! / (2! × 3!) = (5 × 4) / 2 = 10 cara.',
    ),
  ];

  // 5 Soal Bahasa Inggris — SMK Kelas XI
  static const List<QuizQuestion> _englishQuestions = <QuizQuestion>[
    QuizQuestion(
      id: 'bing-1',
      topic: QuizTopic.english,
      prompt:
          'Choose the best expression of suggestion: "You look exhausted after debugging all afternoon. You ___ take a short break."',
      options: <String>['should', 'must not', 'had', 'were'],
      correctIndex: 0,
      explanation:
          'Modal "should" digunakan untuk memberikan saran (suggestion) secara sopan dan natural dalam bahasa Inggris.',
    ),
    QuizQuestion(
      id: 'bing-2',
      topic: QuizTopic.english,
      prompt:
          'Choose the correct passive voice: "The school portal ___ by the eleventh-grade PPLG students last month."',
      options: <String>[
        'launched',
        'is launched',
        'was launched',
        'has launched',
      ],
      correctIndex: 2,
      explanation:
          'Keterangan waktu "last month" menandakan Simple Past Tense, sehingga bentuk pasif subjek tunggal adalah "was + Verb 3" (was launched).',
    ),
    QuizQuestion(
      id: 'bing-3',
      topic: QuizTopic.english,
      prompt:
          'In an Analytical Exposition text, the closing paragraph that restates the writer\'s main position is called...',
      options: <String>[
        'Orientation',
        'Complication',
        'Reiteration',
        'Resolution',
      ],
      correctIndex: 2,
      explanation:
          'Struktur Analytical Exposition terdiri dari Thesis, Arguments, dan Reiteration (penegasan ulang pendapat penulis di bagian akhir).',
    ),
    QuizQuestion(
      id: 'bing-4',
      topic: QuizTopic.english,
      prompt:
          'Complete the cause-and-effect sentence: "___ the scheduled server maintenance, the website was temporarily unavailable."',
      options: <String>['Because', 'Because of', 'Although', 'So that'],
      correctIndex: 1,
      explanation:
          '"Because of" diikuti oleh frasa benda (noun phrase: "the scheduled server maintenance"), sedangkan "Because" harus diikuti klausa.',
    ),
    QuizQuestion(
      id: 'bing-5',
      topic: QuizTopic.english,
      prompt:
          'Complete the conditional sentence: "If I ___ enough time, I would refactor the code before submission."',
      options: <String>['have', 'had', 'will have', 'would have'],
      correctIndex: 1,
      explanation:
          'Conditional Sentence Type 2 memakai pola "If + Simple Past (had), S + would + Verb 1" untuk menyatakan pengandaian saat ini.',
    ),
  ];

  // 5 Soal Kejuruan PPLG — Pemrograman Web (SMK Kelas XI)
  static const List<QuizQuestion> _pplgWebQuestions = <QuizQuestion>[
    QuizQuestion(
      id: 'web-1',
      topic: QuizTopic.pplgWeb,
      prompt:
          'Manfaat utama penggunaan elemen HTML5 semantik seperti <header>, <main>, dan <article> dibanding hanya memakai <div> adalah...',
      options: <String>[
        'Membuat ukuran berkas CSS otomatis menjadi nol',
        'Meningkatkan aksesibilitas screen reader dan pemahaman mesin pencari (SEO)',
        'Menghapus kebutuhan JavaScript di sisi klien',
        'Menggantikan seluruh konfigurasi responsif pada browser',
      ],
      correctIndex: 1,
      explanation:
          'Tag semantik memberi makna struktur konten yang jelas bagi teknologi bantu (aksesibilitas), mesin pencari, dan keterbacaan kode.',
    ),
    QuizQuestion(
      id: 'web-2',
      topic: QuizTopic.pplgWeb,
      prompt:
          'Pada CSS Flexbox dengan flex-direction: row, properti yang mengatur perataan item sepanjang sumbu utama (horizontal) adalah...',
      options: <String>[
        'align-items',
        'justify-content',
        'align-self',
        'flex-wrap',
      ],
      correctIndex: 1,
      explanation:
          'justify-content selalu mengatur distribusi ruang pada main axis (horizontal saat row), sedangkan align-items mengatur cross axis.',
    ),
    QuizQuestion(
      id: 'web-3',
      topic: QuizTopic.pplgWeb,
      prompt:
          'Pada REST API, perbedaan utama antara kode status HTTP 401 Unauthorized dan 403 Forbidden adalah...',
      options: <String>[
        '401 berarti server mati, sedangkan 403 berarti URL tidak ada',
        '401 berarti kredensial autentikasi belum valid, sedangkan 403 berarti pengguna terautentikasi namun tidak punya izin akses',
        '401 hanya untuk method GET, sedangkan 403 hanya untuk method POST',
        'Keduanya memiliki arti yang identik dalam standar HTTP',
      ],
      correctIndex: 1,
      explanation:
          '401 menandakan klien belum terautentikasi (mis. token kosong/kedaluwarsa), sedangkan 403 menandakan identitas dikenal tetapi hak akses ditolak.',
    ),
    QuizQuestion(
      id: 'web-4',
      topic: QuizTopic.pplgWeb,
      prompt:
          'Dalam JavaScript modern, kata kunci "await" digunakan untuk...',
      options: <String>[
        'Menghentikan seluruh eksekusi browser secara permanen',
        'Menunda eksekusi fungsi async hingga sebuah Promise selesai (resolved/rejected)',
        'Mendeklarasikan variabel global yang tidak dapat diubah',
        'Menghapus elemen HTML dari pohon DOM secara langsung',
      ],
      correctIndex: 1,
      explanation:
          'await menunggu hasil penyelesaian Promise di dalam fungsi async sehingga alur asinkron dapat ditulis lebih rapi seperti kode sinkron.',
    ),
    QuizQuestion(
      id: 'web-5',
      topic: QuizTopic.pplgWeb,
      prompt:
          'Langkah pencegahan paling mendasar terhadap serangan Cross-Site Scripting (XSS) pada aplikasi web adalah...',
      options: <String>[
        'Menyimpan password pengguna dalam teks biasa',
        'Melakukan output encoding/escaping dan sanitasi data sebelum dirender ke HTML',
        'Menonaktifkan protokol HTTPS pada server produksi',
        'Menampilkan detail stack trace server langsung ke pengguna',
      ],
      correctIndex: 1,
      explanation:
          'Escaping/encoding mengubah karakter khusus seperti < dan > agar input pengguna diperlakukan sebagai teks, bukan skrip yang dieksekusi browser.',
    ),
  ];

  // 5 Soal Kejuruan PPLG — Basis Data (SMK Kelas XI)
  static const List<QuizQuestion> _pplgDatabaseQuestions = <QuizQuestion>[
    QuizQuestion(
      id: 'db-1',
      topic: QuizTopic.pplgDatabase,
      prompt:
          'Sebuah tabel relasional memenuhi Bentuk Normal Ketiga (3NF) apabila sudah memenuhi 2NF dan...',
      options: <String>[
        'Memiliki minimal tiga kolom kunci utama',
        'Tidak memiliki ketergantungan transitif antar atribut non-kunci',
        'Seluruh datanya disimpan dalam satu tabel tunggal',
        'Tidak diperbolehkan memiliki relasi dengan tabel lain',
      ],
      correctIndex: 1,
      explanation:
          'Pada 3NF, setiap kolom non-kunci harus bergantung langsung hanya pada Primary Key, bukan bergantung pada kolom non-kunci lainnya.',
    ),
    QuizQuestion(
      id: 'db-2',
      topic: QuizTopic.pplgDatabase,
      prompt:
          'Fungsi utama penerapan constraint FOREIGN KEY pada basis data relasional adalah...',
      options: <String>[
        'Memperbesar kapasitas penyimpanan disk server',
        'Menjaga integritas referensial agar nilai relasi selalu merujuk ke data induk yang valid',
        'Mengenkripsi seluruh isi kolom secara otomatis',
        'Mengurutkan baris tabel secara alfabetis saat disimpan',
      ],
      correctIndex: 1,
      explanation:
          'Foreign Key mencegah data yatim (orphan record) dengan memastikan nilai rujukan benar-benar ada pada Primary Key tabel induk.',
    ),
    QuizQuestion(
      id: 'db-3',
      topic: QuizTopic.pplgDatabase,
      prompt:
          'Dalam kueri SQL, klausa yang tepat untuk menyaring kelompok data berdasarkan hasil fungsi agregasi seperti COUNT() atau SUM() adalah...',
      options: <String>['WHERE', 'ORDER BY', 'HAVING', 'DISTINCT'],
      correctIndex: 2,
      explanation:
          'WHERE menyaring baris sebelum pengelompokan, sedangkan HAVING menyaring kelompok setelah GROUP BY dan agregasi dihitung.',
    ),
    QuizQuestion(
      id: 'db-4',
      topic: QuizTopic.pplgDatabase,
      prompt:
          'Hasil yang dikembalikan oleh operasi SQL LEFT JOIN antara tabel A (kiri) dan tabel B (kanan) adalah...',
      options: <String>[
        'Hanya baris yang memiliki pasangan persis di kedua tabel',
        'Seluruh baris dari tabel A, ditambah data tabel B yang cocok atau NULL bila tidak ada pasangan',
        'Seluruh baris dari tabel B saja tanpa kolom tabel A',
        'Hanya baris tabel A yang tidak cocok dengan tabel B',
      ],
      correctIndex: 1,
      explanation:
          'LEFT JOIN mempertahankan semua baris tabel kiri dan mengisi kolom tabel kanan dengan NULL ketika tidak ditemukan kecocokan.',
    ),
    QuizQuestion(
      id: 'db-5',
      topic: QuizTopic.pplgDatabase,
      prompt:
          'Praktik terbaik untuk mencegah celah keamanan SQL Injection pada kueri basis data adalah...',
      options: <String>[
        'Menggabungkan input pengguna langsung ke string SQL dengan operator +',
        'Menggunakan Prepared Statement / Parameterized Query',
        'Menghapus seluruh indeks pada tabel transaksi',
        'Memberikan hak akses SUPERUSER ke seluruh akun aplikasi',
      ],
      correctIndex: 1,
      explanation:
          'Prepared Statement memisahkan struktur perintah SQL dari nilai parameter sehingga input pengguna tidak dapat mengubah logika kueri.',
    ),
  ];

  // 5 Soal Kejuruan PPLG — Pengembangan Aplikasi & RPL (SMK Kelas XI)
  static const List<QuizQuestion> _pplgAppQuestions = <QuizQuestion>[
    QuizQuestion(
      id: 'app-1',
      topic: QuizTopic.pplgApp,
      prompt:
          'Dalam Pemrograman Berorientasi Objek (OOP), konsep menyembunyikan detail data internal kelas dan menyediakan akses terkontrol melalui method disebut...',
      options: <String>[
        'Inheritance',
        'Encapsulation',
        'Overloading',
        'Compilation',
      ],
      correctIndex: 1,
      explanation:
          'Enkapsulasi menjaga integritas state objek dengan membatasi akses langsung ke properti internal dan mengekspos antarmuka yang aman.',
    ),
    QuizQuestion(
      id: 'app-2',
      topic: QuizTopic.pplgApp,
      prompt:
          'Pada aplikasi Flutter yang menggunakan ChangeNotifier sebagai pengelola state, method yang dipanggil untuk memberi tahu UI agar membangun ulang tampilan setelah state berubah adalah...',
      options: <String>[
        'dispose()',
        'notifyListeners()',
        'buildContext()',
        'runApp()',
      ],
      correctIndex: 1,
      explanation:
          'notifyListeners() mengirim sinyal pembaruan kepada seluruh listener seperti ListenableBuilder agar UI sinkron dengan state terbaru.',
    ),
    QuizQuestion(
      id: 'app-3',
      topic: QuizTopic.pplgApp,
      prompt:
          'Tujuan utama menerapkan Separation of Concerns (memisahkan lapisan domain, state, dan UI) pada pengembangan aplikasi adalah...',
      options: <String>[
        'Memperbanyak jumlah berkas agar proyek terlihat besar',
        'Membuat kode lebih modular, mudah diuji, dan aman saat fitur dikembangkan',
        'Menghilangkan kebutuhan pengujian perangkat lunak',
        'Memaksa aplikasi berjalan hanya di satu platform',
      ],
      correctIndex: 1,
      explanation:
          'Pemisahan tanggung jawab mencegah logika bisnis tercampur dengan tampilan sehingga perubahan UI tidak merusak aturan bisnis.',
    ),
    QuizQuestion(
      id: 'app-4',
      topic: QuizTopic.pplgApp,
      prompt:
          'Dalam alur kerja Git tim (GitHub Flow), alasan fitur baru dikembangkan pada branch terpisah sebelum digabung ke branch main adalah...',
      options: <String>[
        'Karena branch main tidak dapat menyimpan lebih dari satu berkas',
        'Menjaga kestabilan kode produksi di main selama pengembangan dan review berlangsung',
        'Agar riwayat commit tim otomatis terhapus setiap hari',
        'Supaya pengembang tidak perlu menyelesaikan konflik kode',
      ],
      correctIndex: 1,
      explanation:
          'Feature branch mengisolasi perubahan baru sehingga dapat diuji dan ditinjau via Pull Request sebelum masuk ke branch utama.',
    ),
    QuizQuestion(
      id: 'app-5',
      topic: QuizTopic.pplgApp,
      prompt:
          'Perbedaan fokus utama antara Unit Test dan Widget Test dalam pengujian aplikasi Flutter adalah...',
      options: <String>[
        'Unit Test menguji satu fungsi atau kelas logika secara terisolasi, sedangkan Widget Test menguji render dan interaksi komponen UI',
        'Unit Test hanya berjalan di Android, sedangkan Widget Test hanya di Web',
        'Unit Test menggantikan kompilasi aplikasi, sedangkan Widget Test menggantikan basis data',
        'Tidak ada perbedaan antara Unit Test dan Widget Test',
      ],
      correctIndex: 0,
      explanation:
          'Unit Test memverifikasi logika murni (seperti kalkulasi skor) dengan cepat, sedangkan Widget Test memastikan tampilan dan aksi tombol bekerja benar.',
    ),
  ];

  static List<QuizQuestion> allQuestions() {
    // Selang-seling seimbang: 1 Umum -> 1 PPLG selama 15 putaran = 30 soal
    final List<QuizQuestion> general = <QuizQuestion>[];
    final List<QuizQuestion> pplg = <QuizQuestion>[];

    for (int i = 0; i < 5; i++) {
      general.add(_indonesianQuestions[i]);
      general.add(_mathQuestions[i]);
      general.add(_englishQuestions[i]);

      pplg.add(_pplgWebQuestions[i]);
      pplg.add(_pplgDatabaseQuestions[i]);
      pplg.add(_pplgAppQuestions[i]);
    }

    final List<QuizQuestion> combined = <QuizQuestion>[];
    for (int i = 0; i < general.length; i++) {
      combined.add(general[i]);
      combined.add(pplg[i]);
    }

    return List<QuizQuestion>.unmodifiable(combined);
  }

  static int get totalQuestionCount =>
      _indonesianQuestions.length +
      _mathQuestions.length +
      _englishQuestions.length +
      _pplgWebQuestions.length +
      _pplgDatabaseQuestions.length +
      _pplgAppQuestions.length;
}
