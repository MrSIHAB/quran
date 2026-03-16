import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/surah_detail_provider.dart';
import '../../data/audio_provider.dart';
import '../../../bookmark/data/bookmark_provider.dart';

class SurahDetailPage extends ConsumerWidget {
  final int surahNumber;
  final String surahName;

  const SurahDetailPage({
    super.key,
    required this.surahNumber,
    required this.surahName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final surahDetailAsync = ref.watch(surahDetailProvider(surahNumber));

    return Scaffold(
      appBar: AppBar(
        title: Text(surahName),
        centerTitle: true,
      ),
      body: surahDetailAsync.when(
        data: (surahDetail) {
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: surahDetail.ayahs.length,
            separatorBuilder: (context, index) => const Divider(height: 32),
            itemBuilder: (context, index) {
              final ayah = surahDetail.ayahs[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${ayah.numberInSurah}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Consumer(
                        builder: (context, ref, child) {
                          final currentlyPlaying = ref.watch(currentlyPlayingUrlProvider);
                          final isPlayingThisAyah = currentlyPlaying == ayah.audioUrl;

                          return Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.bookmark_border),
                                tooltip: 'Bookmark',
                                onPressed: () {
                                  ref.read(lastReadProvider.notifier).saveLastRead(
                                        surahDetail.number,
                                        surahDetail.name,
                                        ayah.numberInSurah,
                                      );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Saved Ayah ${ayah.numberInSurah} to Last Read')),
                                  );
                                },
                              ),
                              IconButton(
                                icon: Icon(isPlayingThisAyah ? Icons.pause_circle_outline : Icons.play_circle_outline),
                                color: isPlayingThisAyah ? Theme.of(context).colorScheme.primary : null,
                                onPressed: () {
                                  ref.read(audioControllerProvider).togglePlay(ayah.audioUrl);
                                },
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    ayah.arabicText,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 28,
                      height: 1.5,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    ayah.translation,
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8),
                    ),
                  ),
                ],
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
