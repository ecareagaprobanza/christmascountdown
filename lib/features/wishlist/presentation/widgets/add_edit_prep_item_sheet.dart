import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/wishlist/prep_item.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/prep_category_meta.dart';
import '../../application/wishlist_providers.dart';

/// Bottom sheet form for creating or editing a [PrepItem]. Pass an existing
/// [editing] item to prefill for edits, or omit it to create a new one.
/// [initialCategory] seeds a new item's category from whatever filter chip
/// is currently selected on the list screen.
Future<void> showAddEditPrepItemSheet(
  BuildContext context,
  WidgetRef ref, {
  PrepItem? editing,
  PrepCategory? initialCategory,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.nightBlue,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (context) => _AddEditPrepItemSheet(editing: editing, initialCategory: initialCategory),
  );
}

class _AddEditPrepItemSheet extends ConsumerStatefulWidget {
  const _AddEditPrepItemSheet({this.editing, this.initialCategory});

  final PrepItem? editing;
  final PrepCategory? initialCategory;

  @override
  ConsumerState<_AddEditPrepItemSheet> createState() => _AddEditPrepItemSheetState();
}

class _AddEditPrepItemSheetState extends ConsumerState<_AddEditPrepItemSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _recipient;
  late final TextEditingController _name;
  late final TextEditingController _price;
  late final TextEditingController _link;
  late final TextEditingController _notes;
  late PrepCategory _category;

  @override
  void initState() {
    super.initState();
    final editing = widget.editing;
    _category = editing?.category ?? widget.initialCategory ?? PrepCategory.gifts;
    _recipient = TextEditingController(text: editing?.recipient ?? '');
    _name = TextEditingController(text: editing?.name ?? '');
    _price = TextEditingController(text: editing?.price?.toString() ?? '');
    _link = TextEditingController(text: editing?.link ?? '');
    _notes = TextEditingController(text: editing?.notes ?? '');
  }

  @override
  void dispose() {
    _recipient.dispose();
    _name.dispose();
    _price.dispose();
    _link.dispose();
    _notes.dispose();
    super.dispose();
  }

  bool get _isGift => _category == PrepCategory.gifts;

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final price = _isGift && _price.text.trim().isNotEmpty ? double.tryParse(_price.text.trim()) : null;
    final link = _isGift && _link.text.trim().isNotEmpty ? _link.text.trim() : null;
    final notes = !_isGift && _notes.text.trim().isNotEmpty ? _notes.text.trim() : null;
    final recipient = _isGift ? _recipient.text.trim() : '';

    final editing = widget.editing;
    if (editing != null) {
      editing
        ..category = _category
        ..recipient = recipient
        ..name = _name.text.trim()
        ..price = price
        ..link = link
        ..notes = notes;
      ref.read(wishlistProvider.notifier).update(editing);
    } else {
      ref.read(wishlistProvider.notifier).add(
            PrepItem(
              id: const Uuid().v4(),
              category: _category,
              recipient: recipient,
              name: _name.text.trim(),
              price: price,
              link: link,
              notes: notes,
            ),
          );
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.editing != null ? l10n.wishlistEditGift : l10n.wishlistAddGift,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final category in PrepCategory.values)
                  ChoiceChip(
                    label: Text(category.label(l10n)),
                    avatar: Icon(category.icon, size: 16),
                    selected: _category == category,
                    onSelected: (_) => setState(() => _category = category),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            if (_isGift) ...[
              TextFormField(
                controller: _recipient,
                decoration: InputDecoration(labelText: l10n.wishlistFieldRecipient),
                validator: (v) => (v == null || v.trim().isEmpty) ? l10n.formFieldRequired : null,
              ),
              const SizedBox(height: 12),
            ],
            TextFormField(
              controller: _name,
              decoration: InputDecoration(labelText: _isGift ? l10n.wishlistFieldGiftName : l10n.prepFieldTitle),
              validator: (v) => (v == null || v.trim().isEmpty) ? l10n.formFieldRequired : null,
            ),
            const SizedBox(height: 12),
            if (_isGift) ...[
              TextFormField(
                controller: _price,
                decoration: InputDecoration(labelText: l10n.wishlistFieldPrice),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  return double.tryParse(v.trim()) == null ? l10n.wishlistFieldPriceInvalid : null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _link,
                decoration: InputDecoration(labelText: l10n.wishlistFieldLink),
                keyboardType: TextInputType.url,
              ),
            ] else
              TextFormField(
                controller: _notes,
                decoration: InputDecoration(labelText: l10n.prepFieldNotes),
                maxLines: 2,
              ),
            const SizedBox(height: 20),
            FilledButton(onPressed: _save, child: Text(l10n.saveLabel)),
          ],
        ),
      ),
    );
  }
}
