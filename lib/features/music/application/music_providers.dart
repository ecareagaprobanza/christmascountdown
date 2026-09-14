import 'package:audio_service/audio_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../../../data/models/music/track.dart';
import '../data/music_repository.dart';

final musicRepositoryProvider = Provider<MusicRepository>((ref) => MusicRepository());

/// Fetched once per app session; the repository itself handles the
/// offline-cache fallback (see `MusicRepository`).
final playlistProvider = FutureProvider<List<Track>>((ref) {
  return ref.watch(musicRepositoryProvider).fetchPlaylist();
});

/// One [AudioPlayer] for the whole app so the mini-player (visible on
/// every tab) and the full player screen share the same live playback
/// state instead of fighting over separate instances.
final audioPlayerProvider = Provider<AudioPlayer>((ref) {
  final player = AudioPlayer();
  // Keeps currentTrackIndexProvider in sync with the player's *actual*
  // current index for every reason it can change — not just the explicit
  // playFromPlaylist() call below, but also next()/previous() (which seek
  // the player directly) and shuffle — so the "now playing" highlight in
  // MusicPlayerScreen never goes stale after skipping tracks.
  final subscription = player.currentIndexStream.listen((index) {
    ref.read(currentTrackIndexProvider.notifier).set(index);
  });
  ref.onDispose(() {
    subscription.cancel();
    player.dispose();
  });
  return player;
});

/// Which track (by index into the currently-loaded playlist) is active,
/// or null before anything has been played this session. Exists
/// separately from `AudioPlayer.currentIndexStream` so the UI can show a
/// "now playing" highlight even before playback state settles.
class CurrentTrackIndexNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void set(int? index) => state = index;
}

final currentTrackIndexProvider = NotifierProvider<CurrentTrackIndexNotifier, int?>(
  CurrentTrackIndexNotifier.new,
);

class MusicPlayerController {
  MusicPlayerController(this._ref);

  final Ref _ref;

  AudioPlayer get _player => _ref.read(audioPlayerProvider);

  /// Loads the full playlist starting at [index] and plays it. Each track
  /// streams through just_audio's `LockCachingAudioSource`, which
  /// transparently caches it to disk as it plays — the "local caching of
  /// the last-played tracks" requirement, with no extra bookkeeping
  /// needed here.
  Future<void> playFromPlaylist(List<Track> playlist, int index) async {
    final sources = playlist
        .map(
          // ignore: experimental_member_use
          (track) => LockCachingAudioSource(
            Uri.parse(track.streamUrl),
            tag: MediaItem(
              id: track.id,
              title: track.title,
              artist: track.artist,
              artUri: track.coverArtUrl != null ? Uri.tryParse(track.coverArtUrl!) : null,
            ),
          ),
        )
        .toList();

    await _player.setAudioSources(sources, initialIndex: index);
    _ref.read(currentTrackIndexProvider.notifier).set(index);
    await _player.play();
  }

  Future<void> togglePlayPause() async {
    if (_player.playing) {
      await _player.pause();
    } else {
      await _player.play();
    }
  }

  Future<void> next() => _player.seekToNext();

  Future<void> previous() => _player.seekToPrevious();

  Future<void> toggleShuffle() => _player.setShuffleModeEnabled(!_player.shuffleModeEnabled);

  /// Cycles off -> all (repeat playlist) -> one (repeat current track).
  Future<void> cycleLoopMode() {
    final next = switch (_player.loopMode) {
      LoopMode.off => LoopMode.all,
      LoopMode.all => LoopMode.one,
      LoopMode.one => LoopMode.off,
    };
    return _player.setLoopMode(next);
  }
}

final musicPlayerControllerProvider = Provider<MusicPlayerController>((ref) {
  return MusicPlayerController(ref);
});
