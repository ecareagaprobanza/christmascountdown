import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/music/track.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/services/ads/banner_ad_widget.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../../countdown/application/countdown_providers.dart';
import '../../application/music_providers.dart';

class MusicPlayerScreen extends ConsumerWidget {
  const MusicPlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(countdownPreferencesProvider);
    final playlistAsync = ref.watch(playlistProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(l10n.musicTitle)),
      body: BannerAdScaffold(
        showAd: false,
        child: ChristmasBackground(
          snowDensity: prefs.snowDensity,
          reduceMotion: prefs.reduceMotion,
          scene: prefs.backgroundScene,
          child: SafeArea(
            child: playlistAsync.when(
              loading: () => const Center(child: CircularProgressIndicator(color: AppColors.warmGold)),
              error: (error, stack) => _EmptyState(message: l10n.musicLoadError),
              data: (playlist) {
                if (playlist.isEmpty) {
                  return _EmptyState(message: l10n.musicEmptyPlaylist);
                }
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                  itemCount: playlist.length,
                  itemBuilder: (context, index) => _TrackRow(track: playlist[index], playlist: playlist, index: index),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _TrackRow extends ConsumerWidget {
  const _TrackRow({required this.track, required this.playlist, required this.index});

  final Track track;
  final List<Track> playlist;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentTrackIndexProvider);
    final isCurrent = currentIndex == index;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () async {
          context.push('/music/now-playing');
          try {
            await ref.read(musicPlayerControllerProvider).playFromPlaylist(playlist, index);
          } catch (error, stackTrace) {
            debugPrint('playFromPlaylist failed for "${track.title}": $error\n$stackTrace');
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('No se pudo reproducir "${track.title}": $error')),
              );
            }
          }
        },
        child: GlassPanel(
          borderRadius: 18,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          tint: isCurrent ? AppColors.warmGold : null,
          child: Row(
            children: [
              Icon(
                isCurrent ? Icons.graphic_eq : Icons.music_note,
                color: isCurrent ? AppColors.warmGold : Colors.white70,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(track.title, style: Theme.of(context).textTheme.titleMedium),
                    Text(track.artist, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70)),
                  ],
                ),
              ),
              if (track.isPremium) const Icon(Icons.lock_outline, color: AppColors.warmGold, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
        ),
      ),
    );
  }
}
