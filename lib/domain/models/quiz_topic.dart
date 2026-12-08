enum QuizTopic {
  mixed,
  indonesian,
  mathematics,
  english,
  pplgWeb,
  pplgDatabase,
  pplgApp;

  bool get isGeneral =>
      this == QuizTopic.indonesian ||
      this == QuizTopic.mathematics ||
      this == QuizTopic.english;

  bool get isPplg =>
      this == QuizTopic.pplgWeb ||
      this == QuizTopic.pplgDatabase ||
      this == QuizTopic.pplgApp;

  String get groupLabel {
    if (isGeneral) {
      return 'Mata Pelajaran Umum';
    }
    if (isPplg) {
      return 'Kejuruan PPLG';
    }
    return 'Umum & Kejuruan PPLG';
  }

  String get label {
    switch (this) {
      case QuizTopic.mixed:
        return 'Umum & Kejuruan PPLG';
      case QuizTopic.indonesian:
        return 'Umum · Bahasa Indonesia';
      case QuizTopic.mathematics:
        return 'Umum · Matematika';
      case QuizTopic.english:
        return 'Umum · Bahasa Inggris';
      case QuizTopic.pplgWeb:
        return 'PPLG · Pemrograman Web';
      case QuizTopic.pplgDatabase:
        return 'PPLG · Basis Data';
      case QuizTopic.pplgApp:
        return 'PPLG · Aplikasi & RPL';
    }
  }
}
