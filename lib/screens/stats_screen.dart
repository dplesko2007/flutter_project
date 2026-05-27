import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import '../models/mood_entry.dart';
import 'mood_screen.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  List<MoodEntry> _entries = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('mood_entries') ?? [];
    setState(() {
      _entries = raw.map(MoodEntry.fromStorage).toList().reversed.toList();
      _loading = false;
    });
  }

  final List<String> _emojis = ['😭', '☹️', '😐', '🙂', '😄'];
  final List<Color> _colors = [
    Color(0xFFE74C3C),
    Color(0xFFE67E22),
    Color(0xFFF1C40F),
    Color(0xFF2ECC71),
    Color(0xFF27AE60),
  ];

  double get _avgMood {
    if (_entries.isEmpty) return 0;
    return _entries.map((e) => e.mood).reduce((a, b) => a + b) / _entries.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _loading
        ? const Center(child: CircularProgressIndicator())
        : Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
              'Статистика',
              style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C2C2C),
              ),
              ),
              const SizedBox(height: 4),
              Text(
              'Всего записей: ${_entries.length}',
              style: const TextStyle(
              fontSize: 14, color: Color(0xFF888888)),
              ),
              const SizedBox(height: 20),

              if (_entries.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                color: const Color(0xFFF0EDF8),
                borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Text(
                    _emojis[_avgMood.round().clamp(1, 5) - 1],
                    style: const TextStyle(fontSize: 40),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Среднее настроение',
                        style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF888888))),
                        Text(
                          _avgMood.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7C5CBF),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Последние записи',
                style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C2C2C)),
              ),
              const SizedBox(height: 12),

              Expanded(
                child: _entries.isEmpty
                ? const Center(
                  child: Text('Записей пока нет',
                  style: TextStyle(color: Color(0xFF888888))))
                : ListView.separated(
                  itemCount: _entries.length,
                  separatorBuilder: (_, __) =>
                  const SizedBox(height: 10),
                  itemBuilder: (_, i) => _buildCard(_entries[i]),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                      builder: (_) => const MoodScreen()),
                      (_) => false,
                    );
                  },
                  child: const Text('Начать заново ↺'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(MoodEntry e) {
    final color = _colors[e.mood - 1];
    final emoji = _emojis[e.mood - 1];
    final dateStr = DateFormat('d MMM, HH:mm').format(e.date);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: color.withOpacity(0.3), width: 2),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 30)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dateStr,
                style: const TextStyle(
                fontSize: 12, color: Color(0xFF888888))),
                const SizedBox(height: 4),
                Text(
                  '${e.personal} · ${e.hobby} · ${e.other}',
                  style: const TextStyle(
                  fontSize: 13, color: Color(0xFF555555)),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '${e.mood}/5',
              style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}