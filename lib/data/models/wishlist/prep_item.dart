import 'package:hive/hive.dart';

enum PrepStatus { pending, bought, wrapped }

/// What kind of Christmas prep this item is — drives which fields the
/// add/edit sheet shows and which icon the tile uses. [gifts] keeps the
/// original recipient/price/link fields; every other category is a plain
/// task with an optional [PrepItem.notes] line.
enum PrepCategory { gifts, shopping, baking, decoration, cards, photos }

/// See the note in `countdown_preferences.dart` re: hand-written adapters.
///
/// Started life as `GiftItem` (a pure gift wishlist). Fields 0-6 are
/// unchanged from that version so existing Hive data keeps loading; fields
/// 7 (`category`) and 8 (`notes`) are read with a default so records saved
/// before this generalization land safely in [PrepCategory.gifts].
class PrepItem extends HiveObject {
  PrepItem({
    required this.id,
    required this.recipient,
    required this.name,
    this.price,
    this.link,
    this.notes,
    PrepStatus status = PrepStatus.pending,
    PrepCategory category = PrepCategory.gifts,
    DateTime? createdAt,
  })  : _statusIndex = status.index,
        _categoryIndex = category.index,
        createdAtEpochMs = (createdAt ?? DateTime.now()).millisecondsSinceEpoch;

  String id;
  String recipient;
  String name;
  double? price;
  String? link;
  String? notes;
  int _statusIndex;
  int _categoryIndex;
  int createdAtEpochMs;

  PrepStatus get status => PrepStatus.values[_statusIndex];
  set status(PrepStatus value) => _statusIndex = value.index;

  PrepCategory get category => PrepCategory.values[_categoryIndex];
  set category(PrepCategory value) => _categoryIndex = value.index;

  DateTime get createdAt => DateTime.fromMillisecondsSinceEpoch(createdAtEpochMs);

  /// Gifts use the full pending/bought/wrapped cycle; every other category
  /// only ever sits in [PrepStatus.pending] or [PrepStatus.wrapped] (used
  /// here to mean "done"), so a single boolean is enough to check.
  bool get isDone => category == PrepCategory.gifts ? status != PrepStatus.pending : status == PrepStatus.wrapped;
}

class PrepItemAdapter extends TypeAdapter<PrepItem> {
  @override
  final int typeId = 3;

  @override
  PrepItem read(BinaryReader reader) {
    final count = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < count; i++) reader.readByte(): reader.read(),
    };
    return PrepItem(
      id: fields[0] as String,
      recipient: fields[1] as String,
      name: fields[2] as String,
      price: fields[3] as double?,
      link: fields[4] as String?,
      status: PrepStatus.values[fields[5] as int? ?? 0],
      createdAt: fields[6] == null ? null : DateTime.fromMillisecondsSinceEpoch(fields[6] as int),
      category: PrepCategory.values[fields[7] as int? ?? 0],
      notes: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, PrepItem obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.recipient)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.link)
      ..writeByte(5)
      ..write(obj._statusIndex)
      ..writeByte(6)
      ..write(obj.createdAtEpochMs)
      ..writeByte(7)
      ..write(obj._categoryIndex)
      ..writeByte(8)
      ..write(obj.notes);
  }
}
