import 'package:go_router/go_router.dart';

import '../../features/advent_calendar/presentation/screens/advent_calendar_screen.dart';
import '../../features/advent_calendar/presentation/screens/advent_day_detail_screen.dart';
import '../../features/countdown/presentation/screens/main_countdown_screen.dart';
import '../../features/music/presentation/screens/music_player_screen.dart';
import '../../features/music/presentation/screens/now_playing_screen.dart';
import '../../features/personalization/presentation/screens/personalization_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/widgets_gallery/presentation/screens/widgets_gallery_screen.dart';
import '../../features/wishlist/presentation/screens/wishlist_screen.dart';
import '../../shared/widgets/app_shell.dart';

/// Top-level navigation. The four main tabs (Countdown, Advent, Music,
/// Wishlist) live inside a [StatefulShellRoute] so [AppShell]'s bottom nav
/// bar persists across them with each tab keeping its own scroll/nav
/// state. Secondary screens (day detail, now-playing, personalization,
/// widget gallery, settings) are pushed on top, hiding the bottom nav —
/// standard behavior for a "drill in" screen.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/', builder: (context, state) => const MainCountdownScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/advent',
            builder: (context, state) => const AdventCalendarScreen(),
            routes: [
              GoRoute(
                path: ':day',
                builder: (context, state) {
                  final day = int.parse(state.pathParameters['day']!);
                  return AdventDayDetailScreen(day: day);
                },
              ),
            ],
          ),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/music',
            builder: (context, state) => const MusicPlayerScreen(),
            routes: [
              GoRoute(path: 'now-playing', builder: (context, state) => const NowPlayingScreen()),
            ],
          ),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/wishlist', builder: (context, state) => const WishlistScreen()),
        ]),
      ],
    ),
    GoRoute(
      path: '/personalization',
      builder: (context, state) => const PersonalizationScreen(),
    ),
    GoRoute(
      path: '/widgets-gallery',
      builder: (context, state) => const WidgetsGalleryScreen(),
    ),
    GoRoute(
      path: '/settings',
      // No ads at all on Settings, per spec.
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
