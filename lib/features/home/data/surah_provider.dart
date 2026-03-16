import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'surah_model.dart';

final surahListProvider = FutureProvider<List<SurahModel>>((ref) async {
  final jsonString = await rootBundle.loadString('assets/json/surah_list.json');
  final data = json.decode(jsonString);
  final List<dynamic> surahsJson = data['data'];
  return surahsJson.map((json) => SurahModel.fromJson(json)).toList();
});
