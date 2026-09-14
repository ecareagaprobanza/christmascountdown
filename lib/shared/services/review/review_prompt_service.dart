import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';

/// Wraps the OS's native "rate this app" prompt (Google Play's In-App
/// Review API on Android, `SKStoreReviewController` on iOS).
///
/// Both platforms deliberately hide two things from the calling app, by
/// design, to stop exactly the kind of gaming a naive "keep asking until
/// they rate" implementation would attempt: whether the dialog was shown
/// at all, and what the user did with it (dismissed, rated, whatever).
/// [requestReview] resolving is not a promise the user saw anything — the
/// OS silently no-ops most calls once its own internal quota (Google:
/// roughly a handful of prompts per app per year; Apple: 3 per app per
/// 365 days) is used up.
///
/// Given that, "never stop asking" is implemented literally as calling
/// this on every eligible cold start (see `main.dart` — from launch #2
/// onward) rather than trying to track an accept/decline outcome that
/// neither platform ever reports back — there is no dismissal to persist
/// against, so there is nothing to stop calling.
abstract final class ReviewPromptService {
  static Future<void> maybePrompt() async {
    try {
      final review = InAppReview.instance;
      if (await review.isAvailable()) {
        await review.requestReview();
      }
    } catch (error, stackTrace) {
      // Best-effort — must never block or crash app startup.
      debugPrint('ReviewPromptService.maybePrompt failed: $error\n$stackTrace');
    }
  }
}
