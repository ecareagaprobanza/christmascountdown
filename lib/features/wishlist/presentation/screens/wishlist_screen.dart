import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/wishlist/prep_item.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/services/ads/banner_ad_widget.dart';
import '../../../../shared/services/ads/native_ad_card.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../countdown/application/countdown_providers.dart';
import '../../application/prep_category_meta.dart';
import '../../application/wishlist_providers.dart';
import '../widgets/add_edit_prep_item_sheet.dart';
import '../widgets/prep_item_tile.dart';

class WishlistScreen extends ConsumerStatefulWidget {
  const WishlistScreen({super.key});

  @override
  ConsumerState<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends ConsumerState<WishlistScreen> {
  PrepCategory? _categoryFilter;
  String? _recipientFilter;

  void _cycleStatus(PrepItem item) {
    final next = item.category == PrepCategory.gifts
        ? switch (item.status) {
            PrepStatus.pending => PrepStatus.bought,
            PrepStatus.bought => PrepStatus.wrapped,
            PrepStatus.wrapped => PrepStatus.pending,
          }
        : (item.isDone ? PrepStatus.pending : PrepStatus.wrapped);
    ref.read(wishlistProvider.notifier).setStatus(item.id, next);
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(countdownPreferencesProvider);
    final allItems = ref.watch(wishlistProvider);
    final recipients = ref.watch(wishlistRecipientsProvider);
    final l10n = AppLocalizations.of(context);

    final items = allItems.where((item) {
      if (_categoryFilter != null && item.category != _categoryFilter) return false;
      if (_categoryFilter == PrepCategory.gifts && _recipientFilter != null && item.recipient != _recipientFilter) {
        return false;
      }
      return true;
    }).toList();

    final doneCount = allItems.where((i) => i.isDone).length;
    final progress = allItems.isEmpty ? 0.0 : doneCount / allItems.length;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(l10n.wishlistTitle)),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.christmasRed,
        onPressed: () => showAddEditPrepItemSheet(context, ref, initialCategory: _categoryFilter),
        child: const Icon(Icons.add),
      ),
      body: BannerAdScaffold(
        showAd: false,
        child: ChristmasBackground(
          snowDensity: prefs.snowDensity,
          reduceMotion: prefs.reduceMotion,
          scene: prefs.backgroundScene,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, kToolbarHeight + 8, 20, 12),
              child: Column(
                children: [
                  if (allItems.isNotEmpty) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: AppColors.glassTintDark,
                        valueColor: const AlwaysStoppedAnimation(AppColors.pineGreen),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.wishlistSortedProgress(doneCount, allItems.length),
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 8),
                  ],
                  SizedBox(
                    height: 36,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _FilterChip(
                          label: l10n.wishlistFilterAll,
                          selected: _categoryFilter == null,
                          onTap: () => setState(() {
                            _categoryFilter = null;
                            _recipientFilter = null;
                          }),
                        ),
                        for (final category in PrepCategory.values)
                          _FilterChip(
                            label: category.label(l10n),
                            icon: category.icon,
                            selected: _categoryFilter == category,
                            onTap: () => setState(() {
                              _categoryFilter = category;
                              _recipientFilter = null;
                            }),
                          ),
                      ],
                    ),
                  ),
                  if (_categoryFilter == PrepCategory.gifts && recipients.length > 1) ...[
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 36,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _FilterChip(
                            label: l10n.wishlistFilterAll,
                            selected: _recipientFilter == null,
                            onTap: () => setState(() => _recipientFilter = null),
                          ),
                          for (final recipient in recipients)
                            _FilterChip(
                              label: recipient,
                              selected: _recipientFilter == recipient,
                              onTap: () => setState(() => _recipientFilter = recipient),
                            ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Expanded(
                    child: items.isEmpty
                        ? Center(
                            child: Text(
                              allItems.isEmpty ? l10n.wishlistEmptyNone : l10n.wishlistEmptyFiltered,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                              textAlign: TextAlign.center,
                            ),
                          )
                        : ListView.builder(
                            itemCount: items.length + (items.length > 4 ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index == 4 && items.length > 4) return const NativeAdCard();
                              final itemIndex = index > 4 ? index - 1 : index;
                              final item = items[itemIndex];
                              return PrepItemTile(
                                item: item,
                                onTap: () => showAddEditPrepItemSheet(context, ref, editing: item),
                                onDelete: () => ref.read(wishlistProvider.notifier).remove(item.id),
                                onStatusCycle: () => _cycleStatus(item),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap, this.icon});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Chip(
          avatar: icon == null ? null : Icon(icon, size: 16),
          label: Text(label),
          backgroundColor: selected ? AppColors.christmasRed : Colors.white.withValues(alpha: 0.08),
          side: BorderSide(color: selected ? AppColors.warmGold : AppColors.glassBorder),
        ),
      ),
    );
  }
}
