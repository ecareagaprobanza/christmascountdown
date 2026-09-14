import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../countdown/application/countdown_providers.dart';
import '../../application/music_providers.dart';

class NowPlayingScreen extends ConsumerWidget {
  const NowPlayingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(countdownPreferencesProvider);
    final player = ref.watch(audioPlayerProvider);
    final controller = ref.watch(musicPlayerControllerProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: ChristmasBackground(
        snowDensity: prefs.snowDensity,
        reduceMotion: prefs.reduceMotion,
        scene: prefs.backgroundScene,
        child: SafeArea(
          child: StreamBuilder<SequenceState?>(
            stream: player.sequenceStateStream,
            builder: (context, snapshot) {
              final mediaItem = snapshot.data?.currentSource?.tag as MediaItem?;
              if (mediaItem == null) {
                return Center(
                  child: Text(
                    AppLocalizations.of(context).musicNothingPlaying,
                    style: const TextStyle(color: Colors.white70),
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                // Scrolls instead of hard-overflowing on short devices or at
                // large accessibility text-scale factors — mirrors the same
                // LayoutBuilder + SingleChildScrollView + minHeight pattern
                // used in main_countdown_screen.dart, still centering the
                // content when it fits.
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _AlbumArt(artUri: mediaItem.artUri),
                          const SizedBox(height: 32),
                          Text(
                            mediaItem.title,
                            textAlign: TextAlign.center,
                            style: AppTextTheme.accentLockup(
                              AppColors.snowWhite,
                              size: 26,
                            ),
                          ),
                          const SizedBox(height: 6),
                          if (mediaItem.artist != null)
                            Text(
                              mediaItem.artist!,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: Colors.white70),
                            ),
                          const SizedBox(height: 24),
                          _ProgressBar(player: player),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              StreamBuilder<bool>(
                                stream: player.shuffleModeEnabledStream,
                                builder: (context, snap) => IconButton(
                                  onPressed: controller.toggleShuffle,
                                  icon: Icon(
                                    Icons.shuffle,
                                    color: (snap.data ?? false)
                                        ? AppColors.warmGold
                                        : Colors.white54,
                                  ),
                                ),
                              ),
                              IconButton(
                                iconSize: 36,
                                onPressed: controller.previous,
                                icon: const Icon(
                                  Icons.skip_previous,
                                  color: AppColors.snowWhite,
                                ),
                              ),
                              StreamBuilder<PlayerState>(
                                stream: player.playerStateStream,
                                builder: (context, snap) {
                                  final playing = snap.data?.playing ?? false;
                                  return IconButton(
                                    iconSize: 56,
                                    onPressed: controller.togglePlayPause,
                                    icon: Icon(
                                      playing
                                          ? Icons.pause_circle_filled
                                          : Icons.play_circle_filled,
                                      color: AppColors.warmGold,
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                iconSize: 36,
                                onPressed: controller.next,
                                icon: const Icon(
                                  Icons.skip_next,
                                  color: AppColors.snowWhite,
                                ),
                              ),
                              StreamBuilder<LoopMode>(
                                stream: player.loopModeStream,
                                builder: (context, snap) {
                                  final mode = snap.data ?? LoopMode.off;
                                  return IconButton(
                                    onPressed: controller.cycleLoopMode,
                                    icon: Icon(
                                      mode == LoopMode.one
                                          ? Icons.repeat_one
                                          : Icons.repeat,
                                      color: mode == LoopMode.off
                                          ? Colors.white54
                                          : AppColors.warmGold,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Track.coverArtUrl is fetched and attached to every MediaItem (see
/// music_providers.dart) but previously had no UI consumer anywhere in the
/// app — this and mini_player.dart's equivalent are the first things that
/// actually display it, falling back to the original gradient + tree emoji
/// tile when there's no art URL or it fails to load.
class _AlbumArt extends StatelessWidget {
  const _AlbumArt({required this.artUri});

  final Uri? artUri;

  @override
  Widget build(BuildContext context) {
    final uri = artUri;
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        width: 220,
        height: 220,
        child: uri == null
            ? const _AlbumArtPlaceholder()
            : Image.network(
                uri.toString(),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const _AlbumArtPlaceholder(),
              ),
      ),
    );
  }
}

class _AlbumArtPlaceholder extends StatelessWidget {
  const _AlbumArtPlaceholder();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.pineGreen, AppColors.nightBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(child: Text('🎄', style: TextStyle(fontSize: 72))),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.player});

  final AudioPlayer player;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Duration>(
      stream: player.positionStream,
      builder: (context, snapshot) {
        final position = snapshot.data ?? Duration.zero;
        final duration = player.duration ?? Duration.zero;
        final value = duration.inMilliseconds == 0
            ? 0.0
            : position.inMilliseconds / duration.inMilliseconds;
        return Column(
          children: [
            SliderTheme(
              data: SliderTheme.of(context).copyWith(trackHeight: 3),
              child: Slider(
                value: value.clamp(0.0, 1.0),
                onChanged: (v) {
                  if (duration > Duration.zero) {
                    player.seek(duration * v);
                  }
                },
                activeColor: AppColors.warmGold,
                inactiveColor: Colors.white24,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _format(position),
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
                Text(
                  _format(duration),
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  String _format(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
