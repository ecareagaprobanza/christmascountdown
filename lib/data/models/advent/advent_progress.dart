import 'package:hive/hive.dart';

/// Tracks which Advent Calendar doors the user has opened for a given year.
/// One instance per year is stored in the box (keyed by year as a string),
/// so progress naturally resets each December without any migration logic.
///
/// See the note in `countdown_preferences.dart` re: hand-written adapters.
class AdventProgress extends HiveObject {
  AdventProgress({
    required this.year,
    Map<int, int>? openedDayEpochMs,
    Map<int, bool>? miniGameCompleted,
  })  : openedDayEpochMs = openedDayEpochMs ?? {},
        miniGameCompleted = miniGameCompleted ?? {};

  int year;

  /// Door number (1-25) -> epoch-ms timestamp when it was first opened.
  Map<int, int> openedDayEpochMs;

  /// Door number -> whether its mini-game (if any) has been completed.
  Map<int, bool> miniGameCompleted;

  bool isOpened(int day) => openedDayEpochMs.containsKey(day);

  DateTime? openedAt(int day) {
    final ms = openedDayEpochMs[day];
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  void markOpened(int day) {
    openedDayEpochMs.putIfAbsent(day, () => DateTime.now().millisecondsSinceEpoch);
  }

  int get openedCount => openedDayEpochMs.length;
}

class AdventProgressAdapter extends TypeAdapter<AdventProgress> {
  @override
  final int typeId = 1;

  @override
  AdventProgress read(BinaryReader reader) {
    final count = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < count; i++) reader.readByte(): reader.read(),
    };
    return AdventProgress(
      year: fields[0] as int,
      openedDayEpochMs: (fields[1] as Map).cast<int, int>(),
      miniGameCompleted: (fields[2] as Map).cast<int, bool>(),
    );
  }

  @override
  void write(BinaryWriter writer, AdventProgress obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.year)
      ..writeByte(1)
      ..write(obj.openedDayEpochMs)
      ..writeByte(2)
      ..write(obj.miniGameCompleted);
  }
}
