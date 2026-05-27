import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mood_entry.dart';
import 'stats_screen.dart';

class MessageScreen extends StatefulWidget {
  final int mood;
  final String personal;
  final String hobby;
  final String other;

  const MessageScreen({
  super.key,
  required this.mood,
  required this.personal,
  required this.hobby,
  required this.other,
  });

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final List<String> _badMessages = [
    'Ты со всем справишься! 💪',
    'У тебя всё обязательно получится! 🌟',
    'Каждый день — это новый шанс. Верь в себя! ✨',
    'Даже в самый тёмный момент есть свет. Держись! 🌈',
    'Ты сильнее, чем думаешь. Всё пройдёт! 🤗',
  ];

  final List<String> _goodMessages = [
    'Отличный день — держи этот заряд! 🌟',
    'Так держать! Ты молодец! 🎉',
    'Твоё настроение заряжает окружающих! ☀️',
    'Ты на правильном пути! Продолжай! 🚀',
  ];

  bool get _isBad => widget.mood <= 2;

  String get _message {
    final list = _isBad ? _badMessages : _goodMessages;
    list.shuffle();
    return list.first;
  }

  @override
  void initState() {
    super.initState();
    _saveEntry();
  }

  Future<void> _saveEntry() async {
    final prefs = await SharedPreferences.getInstance();
    final entries = prefs.getStringList('mood_entries') ?? [];
    final entry = MoodEntry(
      mood: widget.mood,
      personal: widget.personal,
      hobby: widget.hobby,
      other: widget.other,
      date: DateTime.now(),
    );
    entries.add(entry.toStorage());
    // Храним последние 30 записей
    if (entries.length > 30) entries.removeAt(0);
    await prefs.setStringList('mood_entries', entries);
  }

  @override
  Widget build(BuildContext context) {
    final emojis = ['😭', '☹️', '😐', '🙂', '😄'];
    final emoji = emojis[widget.mood - 1];

    return Scaffold(
      body: SafeArea(
      child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 80)),
              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: _isBad
                  ? const Color(0xFFFFF0F0)
                  : const Color(0xFFF0FFF4),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _isBad
                      ? const Color(0xFFFFCCCC)
                      : const Color(0xFFB2F5C8),
                    width: 2,
                  ),
                ),
                child: Text(
                  _message,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _isBad
                      ? const Color(0xFFC0392B)
                      : const Color(0xFF27AE60),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                color: const Color(0xFFF0EDF8),
                borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _reasonRow('👥 Личное', widget.personal),
                    const SizedBox(height: 8),
                    _reasonRow('🎨 Хобби', widget.hobby),
                    const SizedBox(height: 8),
                    _reasonRow('💡 Другое', widget.other),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const StatsScreen()),
                    );
                  },
                  child: const Text('Посмотреть статистику →'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _reasonRow(String label, String value) {
      return Row(
      children: [
        Text(label,
          style: const TextStyle(
          fontSize: 13,
          color: Color(0xFF888888),
          fontWeight: FontWeight.bold)),
        const Spacer(),
          Text(value,
          style: const TextStyle(
          fontSize: 13,
          color: Color(0xFF7C5CBF),
          fontWeight: FontWeight.bold)),
      ],
    );
  }
}