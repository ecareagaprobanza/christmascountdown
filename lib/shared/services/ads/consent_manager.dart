import 'dart:async';
import 'dart:io' show Platform;

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Resolves consent before any ad is requested, in the order the spec
/// calls for: **ATT prompt (iOS) → UMP consent → ad requests**. Nothing in
/// this app should call `MobileAds.instance.initialize()` or request an ad
/// directly — always go through [ConsentManager.ensureReady], which
/// gates on this sequence and is idempotent (safe to call from every ad
/// manager's init path; the underlying work only happens once).
abstract final class ConsentManager {
  static bool _readyForAds = false;
  static Future<void>? _inFlight;

  static bool get isReadyForAds => _readyForAds;

  /// Runs the ATT -> UMP -> SDK-init sequence exactly once (subsequent
  /// calls await the same in-flight future, or return immediately once
  /// it has completed). Call this before requesting any ad.
  static Future<void> ensureReady() {
    if (_readyForAds) return Future.value();
    return _inFlight ??= _run();
  }

  static Future<void> _run() async {
    try {
      if (Platform.isIOS) {
        await _requestAppTrackingTransparency();
      }
      await _requestUmpConsent();
      await MobileAds.instance.initialize();
    } catch (error, stackTrace) {
      // Consent/init failures must not brick the app — ads simply won't
      // load (each ad manager already treats a failed load as a no-op).
      debugPrint('ConsentManager.ensureReady failed: $error\n$stackTrace');
    } finally {
      _readyForAds = true;
    }
  }

  static Future<void> _requestAppTrackingTransparency() async {
    final status = await AppTrackingTransparency.trackingAuthorizationStatus;
    if (status == TrackingStatus.notDetermined) {
      // Apple's guidance: show this after any of your own onboarding UI,
      // so the user has context before the system prompt appears. Given
      // this runs from ConsentManager.ensureReady (called once at app
      // start, after onboarding — see main.dart), that's already true.
      await AppTrackingTransparency.requestTrackingAuthorization();
    }
  }

  static Future<void> _requestUmpConsent() async {
    final completer = Completer<void>();
    final params = ConsentRequestParameters(
      consentDebugSettings: kDebugMode
          ? ConsentDebugSettings(debugGeography: DebugGeography.debugGeographyEea)
          : null,
    );

    ConsentInformation.instance.requestConsentInfoUpdate(
      params,
      () async {
        try {
          final formAvailable = await ConsentInformation.instance.isConsentFormAvailable();
          if (formAvailable) {
            await ConsentForm.loadAndShowConsentFormIfRequired((formError) {
              if (formError != null) {
                debugPrint('UMP consent form error: ${formError.message}');
              }
              if (!completer.isCompleted) completer.complete();
            });
          } else {
            if (!completer.isCompleted) completer.complete();
          }
        } catch (error) {
          if (!completer.isCompleted) completer.complete();
        }
      },
      (formError) {
        debugPrint('UMP consent info update failed: ${formError.message}');
        if (!completer.isCompleted) completer.complete();
      },
    );

    return completer.future;
  }

  /// Re-opens the privacy options form (required entry point once consent
  /// has already been collected — wire this to a "Privacy Options" row in
  /// Settings, per UMP policy requirements for EEA/UK users).
  static Future<void> showPrivacyOptionsFormIfRequired() async {
    final status = await ConsentInformation.instance.getPrivacyOptionsRequirementStatus();
    if (status != PrivacyOptionsRequirementStatus.required) return;
    await ConsentForm.showPrivacyOptionsForm((formError) {
      if (formError != null) {
        debugPrint('Privacy options form error: ${formError.message}');
      }
    });
  }
}
