import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../data/local/hive/hive_boxes.dart';
import '../../../data/models/wishlist/prep_item.dart';

/// Hive-backed Christmas Prep List (gifts, shopping, baking, decoration,
/// cards, photos). Each [PrepItem] is stored under its own `id` key in the
/// box; [build] is a pure read (see the note in `countdown_providers.dart`
/// re: why `Notifier.build()` must never write), and every mutation method
/// persists then replaces `state` with a new list so watchers reliably
/// rebuild.
class WishlistNotifier extends Notifier<List<PrepItem>> {
  Box<PrepItem> get _box => Hive.box<PrepItem>(HiveBoxes.wishlist);

  @override
  List<PrepItem> build() {
    final items = _box.values.toList();
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  void add(PrepItem item) {
    _box.put(item.id, item);
    state = [item, ...state];
  }

  void update(PrepItem item) {
    _box.put(item.id, item);
    state = [for (final existing in state) existing.id == item.id ? item : existing];
  }

  void remove(String id) {
    _box.delete(id);
    state = state.where((item) => item.id != id).toList();
  }

  void setStatus(String id, PrepStatus status) {
    final item = state.firstWhere((item) => item.id == id);
    item.status = status;
    update(item);
  }
}

final wishlistProvider = NotifierProvider<WishlistNotifier, List<PrepItem>>(WishlistNotifier.new);

/// Distinct recipient names among the *gift* items, for the recipient
/// sub-filter shown only while the Gifts category is selected.
final wishlistRecipientsProvider = Provider<List<String>>((ref) {
  final items = ref.watch(wishlistProvider);
  return items
      .where((item) => item.category == PrepCategory.gifts)
      .map((item) => item.recipient)
      .toSet()
      .toList()
    ..sort();
});
