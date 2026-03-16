import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Initialize this in main.dart');
});

final lastReadProvider = NotifierProvider<LastReadNotifier, LastReadState?>(
  LastReadNotifier.new,
);

class LastReadState {
  final int surahNumber;
  final String surahName;
  final int ayahNumber;

  LastReadState({
    required this.surahNumber,
    required this.surahName,
    required this.ayahNumber,
  });

  Map<String, dynamic> toJson() => {
        'surahNumber': surahNumber,
        'surahName': surahName,
        'ayahNumber': ayahNumber,
      };
}

class LastReadNotifier extends Notifier<LastReadState?> {
  static const _keySurahNumber = 'last_read_surah_number';
  static const _keySurahName = 'last_read_surah_name';
  static const _keyAyahNumber = 'last_read_ayah_number';

  @override
  LastReadState? build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return _loadFromPrefs(prefs);
  }

  static LastReadState? _loadFromPrefs(SharedPreferences prefs) {
    if (prefs.containsKey(_keySurahNumber)) {
      return LastReadState(
        surahNumber: prefs.getInt(_keySurahNumber)!,
        surahName: prefs.getString(_keySurahName) ?? '',
        ayahNumber: prefs.getInt(_keyAyahNumber) ?? 1,
      );
    }
    return null;
  }

  void saveLastRead(int surahNumber, String surahName, int ayahNumber) {
    state = LastReadState(
      surahNumber: surahNumber,
      surahName: surahName,
      ayahNumber: ayahNumber,
    );
    final prefs = ref.read(sharedPreferencesProvider);
    prefs.setInt(_keySurahNumber, surahNumber);
    prefs.setString(_keySurahName, surahName);
    prefs.setInt(_keyAyahNumber, ayahNumber);
  }
}
