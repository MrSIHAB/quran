import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'surah_detail_model.dart';

final surahDetailProvider = FutureProvider.family<SurahDetailModel, int>((ref, surahNumber) async {
  // Load JSON bundles
  final uthmaniString = await rootBundle.loadString('assets/json/quran_uthmani.json');
  final asadString = await rootBundle.loadString('assets/json/quran_en_asad.json');
  
  final uthmaniData = json.decode(uthmaniString)['data']['surahs'];
  final asadData = json.decode(asadString)['data']['surahs'];
  
  // Find specific surahs
  final arabicEdition = uthmaniData.firstWhere((element) => element['number'] == surahNumber);
  final translationEdition = asadData.firstWhere((element) => element['number'] == surahNumber);

  final ayahs = <AyahModel>[];
  for (int i = 0; i < arabicEdition['ayahs'].length; i++) {
      // Audio isn't fully offline-bundled yet (size limit), so create a fallback URL for now over the network if they choose to play audio. 
      // The audio API url corresponds to standard format: https://cdn.islamic.network/quran/audio/128/ar.alafasy/{ayah_number}.mp3
      // We calculate absolute ayah number by looking at arabicEdition['ayahs'][i]['number']
      final absoluteAyahNumber = arabicEdition['ayahs'][i]['number'];
      final audioUrl = 'https://cdn.islamic.network/quran/audio/128/ar.alafasy/$absoluteAyahNumber.mp3';

      ayahs.add(AyahModel(
        numberInSurah: arabicEdition['ayahs'][i]['numberInSurah'],
        arabicText: arabicEdition['ayahs'][i]['text'],
        translation: translationEdition['ayahs'][i]['text'],
        audioUrl: audioUrl,
      ));
  }

  return SurahDetailModel(
    number: arabicEdition['number'],
    name: arabicEdition['name'],
    englishName: arabicEdition['englishName'],
    ayahs: ayahs,
  );
});
