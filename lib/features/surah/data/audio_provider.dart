import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final audioPlayerProvider = Provider<AudioPlayer>((ref) {
  final player = AudioPlayer();
  ref.onDispose(() => player.dispose());
  return player;
});

class CurrentlyPlayingUrlNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void setUrl(String? url) {
    state = url;
  }
}

final currentlyPlayingUrlProvider =
    NotifierProvider<CurrentlyPlayingUrlNotifier, String?>(
        CurrentlyPlayingUrlNotifier.new);

class AudioController {
  final AudioPlayer _player;
  final CurrentlyPlayingUrlNotifier _currentlyPlayingUrlNotifier;
  final String? _currentUrlState;

  AudioController(this._player, this._currentlyPlayingUrlNotifier, this._currentUrlState);

  Future<void> togglePlay(String url) async {
    if (_currentUrlState == url) {
      if (_player.state == PlayerState.playing) {
        await _player.pause();
      } else {
        await _player.resume();
      }
    } else {
      await _player.play(UrlSource(url));
      _currentlyPlayingUrlNotifier.setUrl(url);
    }
  }

  Stream<PlayerState> get onPlayerStateChanged => _player.onPlayerStateChanged;
}

final audioControllerProvider = Provider<AudioController>((ref) {
  final player = ref.watch(audioPlayerProvider);
  final urlNotifier = ref.watch(currentlyPlayingUrlProvider.notifier);
  final urlState = ref.watch(currentlyPlayingUrlProvider);
  return AudioController(player, urlNotifier, urlState);
});
