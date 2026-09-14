import 'package:flutter/material.dart';

import '../../../../data/models/wishlist/prep_item.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// Icon + localized label for each [PrepCategory] — shared by the filter
/// chips, the tile badge, and the add/edit sheet's category picker so the
/// three stay visually consistent.
extension PrepCategoryMeta on PrepCategory {
  IconData get icon => switch (this) {
        PrepCategory.gifts => Icons.card_giftcard_rounded,
        PrepCategory.shopping => Icons.shopping_cart_rounded,
        PrepCategory.baking => Icons.cookie_rounded,
        PrepCategory.decoration => Icons.auto_awesome_rounded,
        PrepCategory.cards => Icons.mail_rounded,
        PrepCategory.photos => Icons.photo_camera_rounded,
      };

  String label(AppLocalizations l10n) => switch (this) {
        PrepCategory.gifts => l10n.prepCategoryGifts,
        PrepCategory.shopping => l10n.prepCategoryShopping,
        PrepCategory.baking => l10n.prepCategoryBaking,
        PrepCategory.decoration => l10n.prepCategoryDecoration,
        PrepCategory.cards => l10n.prepCategoryCards,
        PrepCategory.photos => l10n.prepCategoryPhotos,
      };
}
