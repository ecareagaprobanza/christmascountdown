import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';

import '../../../../core/theme/app_colors.dart';
import '../../application/music_providers.dart';

/// Persistent mini-player, meant to sit just above the bottom nav bar (see
/// `AppShell`) — only renders once something has actually been played
/// this session, per spec ("mini-player persistent across screens").
class MiniPlayer extends ConsumerWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audioPlayerProvider);
    final controller = ref.watch(musicPlayerControllerProvider);

    return StreamBuilder<SequenceState?>(
      stream: player.sequenceStateStream,
      builder: (context, snapshot) {
        final mediaItem = snapshot.data?.currentSource?.tag as MediaItem?;
        if (mediaItem == null) return const SizedBox.shrink();

        return Padding(
          // Only applied while the pill itself is rendered — this widget
          // collapses to a zero-size SizedBox above when nothing has
          // played yet, and a fixed padding placed outside this widget
          // (e.g. in AppShell) would still reserve that space even then,
          // leaving a dead gap between the banner ad and the nav bar.
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: GestureDetector(
            onTap: () => context.push('/music/now-playing'),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.glassFillDark,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.glassBorder),
              ),
              child: Row(
                children: [
                  _MiniPlayerArt(artUri: mediaItem.artUri),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          mediaItem.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        if (mediaItem.artist != null)
                          Text(
                            mediaItem.artist!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.white60),
                          ),
                      ],
                    ),
                  ),
                  StreamBuilder<PlayerState>(
                    stream: player.playerStateStream,
                    builder: (context, stateSnapshot) {
                      final playing = stateSnapshot.data?.playing ?? false;
                      return IconButton(
                        onPressed: controller.togglePlayPause,
                        icon: Icon(playing ? Icons.pause : Icons.play_arrow, color: AppColors.warmGold),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Track.coverArtUrl is fetched and attached to every MediaItem (see
/// music_providers.dart) but previously had no UI consumer anywhere in the
/// app — this and now_playing_screen.dart's equivalent are the first
/// things that actually display it, falling back to the plain note emoji
/// when there's no art URL or it fails to load.
class _MiniPlayerArt extends StatelessWidget {
  const _MiniPlayerArt({required this.artUri});

  final Uri? artUri;

  @override
  Widget build(BuildContext context) {
    final uri = artUri;
    if (uri == null) return const Text('🎵', style: TextStyle(fontSize: 18));
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Image.network(
        uri.toString(),
        width: 32,
        height: 32,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Text('🎵', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
