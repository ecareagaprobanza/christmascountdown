// Basic smoke test: the app boots to the Main Countdown screen without
// throwing and today's countdown digits render. Uses a temp directory for
// Hive storage directly (bypassing `Hive.initFlutter`'s path_provider
// platform channel, which isn't available under `flutter test`).
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:christmas_countdown/app.dart';
import 'package:christmas_countdown/data/local/hive/hive_boxes.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('christmas_countdown_test');
    Hive.init(tempDir.path);
    await HiveBoxes.initForTesting();
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
  });

  testWidgets(
    'boots to the Main Countdown screen',
    (WidgetTester tester) async {
      await tester.pumpWidget(const ProviderScope(child: ChristmasCountdownApp()));
      await tester.pump();
      // AppSplashGate shows a branded splash until consent resolution +
      // the bounded cold-start App Open ad attempt finish — both use real
      // Timers, so advancing the fake clock past their timeouts resolves
      // them without waiting in real time.
      await tester.pump(const Duration(seconds: 15));

      expect(find.text('Christmas Countdown'), findsOneWidget);
      expect(find.text('DAYS'), findsOneWidget);
    },
    timeout: const Timeout(Duration(seconds: 20)),
  );
}
