import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/wishlist/prep_item.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../application/prep_category_meta.dart';

class PrepItemTile extends StatelessWidget {
  const PrepItemTile({
    super.key,
    required this.item,
    required this.onStatusCycle,
    required this.onTap,
    required this.onDelete,
  });

  final PrepItem item;
  final VoidCallback onStatusCycle;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isGift = item.category == PrepCategory.gifts;
    final subtitle = isGift
        ? (item.price != null ? '${item.recipient} · \$${item.price!.toStringAsFixed(2)}' : item.recipient)
        : item.notes;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassPanel(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              _StatusBadge(item: item, onTap: onStatusCycle),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(item.category.icon, color: Colors.white54, size: 14),
                        const SizedBox(width: 6),
                        Expanded(child: Text(item.name, style: Theme.of(context).textTheme.titleMedium)),
                      ],
                    ),
                    if (subtitle != null && subtitle.isNotEmpty)
                      Text(subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70)),
                  ],
                ),
              ),
              if (isGift && item.link != null)
                IconButton(
                  onPressed: () => launchUrl(Uri.parse(item.link!), mode: LaunchMode.externalApplication),
                  icon: const Icon(Icons.open_in_new, color: AppColors.snowWhite, size: 20),
                ),
              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete_outline, color: AppColors.snowWhite.withValues(alpha: 0.6), size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.item, required this.onTap});

  final PrepItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isGift = item.category == PrepCategory.gifts;
    final (icon, color) = isGift
        ? switch (item.status) {
            PrepStatus.pending => (Icons.radio_button_unchecked, Colors.white54),
            PrepStatus.bought => (Icons.shopping_bag, AppColors.warmGold),
            PrepStatus.wrapped => (Icons.card_giftcard, AppColors.pineGreen),
          }
        : (item.isDone ? (Icons.check_circle, AppColors.hollyGreen) : (Icons.radio_button_unchecked, Colors.white54));

    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        // 22dp radius = 44dp diameter, the commonly recommended minimum
        // touch target size (was 36dp, slightly under it).
        radius: 22,
        backgroundColor: Colors.white.withValues(alpha: 0.08),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}
