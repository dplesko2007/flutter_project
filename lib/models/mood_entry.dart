class MoodEntry {
  final int mood; // 1–5
  final String personal;
  final String hobby;
  final String other;
  final DateTime date;

  MoodEntry({
    required this.mood,
    required this.personal,
    required this.hobby,
    required this.other,
    required this.date,
  });

  String toStorage() =>
  '$mood|$personal|$hobby|$other|${date.millisecondsSinceEpoch}';

  static MoodEntry fromStorage(String s) {
    final p = s.split('|');
    return MoodEntry(
      mood: int.parse(p[0]),
      personal: p[1],
      hobby: p[2],
      other: p[3],
      date: DateTime.fromMillisecondsSinceEpoch(int.parse(p[4])),
    );
  }
}