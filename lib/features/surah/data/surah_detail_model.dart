class AyahModel {
  final int numberInSurah;
  final String arabicText;
  final String translation;
  final String audioUrl;

  AyahModel({
    required this.numberInSurah,
    required this.arabicText,
    required this.translation,
    required this.audioUrl,
  });
}

class SurahDetailModel {
  final int number;
  final String name;
  final String englishName;
  final List<AyahModel> ayahs;

  SurahDetailModel({
    required this.number,
    required this.name,
    required this.englishName,
    required this.ayahs,
  });
}
