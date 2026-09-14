import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../../core/theme/app_colors.dart';
import 'native_ad_manager.dart';

/// A single native ad slot, styled to sit naturally in a scrollable list
/// (wishlist rows, Advent day details) rather than reading as a jarring
/// generic ad block. Takes an ad from [nativeAdManager]'s preloaded pool
/// on mount and disposes it on unmount — the one part of the "native ad
/// bugs" class the spec calls out explicitly (never skip the dispose).
class NativeAdCard extends StatefulWidget {
  const NativeAdCard({super.key});

  /// Fixed height matching the native factory's XML/SwiftUI layout on
  /// both platforms — a mismatch here is exactly the "Ad view too
  /// small/wide" class of error the spec warns about.
  static const double height = 120;

  @override
  State<NativeAdCard> createState() => _NativeAdCardState();
}

class _NativeAdCardState extends State<NativeAdCard> {
  NativeAd? _ad;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ad = nativeAdManager.take();
      if (ad != null) setState(() => _ad = ad);
    });
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    if (ad == null) return const SizedBox.shrink();

    return Container(
      height: NativeAdCard.height,
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.glassBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: AdWidget(ad: ad),
    );
  }
}
