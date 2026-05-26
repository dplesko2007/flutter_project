import 'package:flutter/material.dart';
import 'reasons_screen.dart';

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  int? _selected;

  final List<Map<String, dynamic>> _moods = [
  {'emoji': '😭', 'label': 'Ужасно', 'color': Color(0xFFE74C3C)},
  {'emoji': '☹️', 'label': 'Плохо', 'color': Color(0xFFE67E22)},
  {'emoji': '😐', 'label': 'Нейтрально','color': Color(0xFFF1C40F)},
  {'emoji': '🙂', 'label': 'Хорошо', 'color': Color(0xFF2ECC71)},
  {'emoji': '😄', 'label': 'Отлично', 'color': Color(0xFF27AE60)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 32),
              const Text(
              'Дневник настроения',
              style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C2C2C),
              ),
              textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
              'Как ты себя чувствуешь сегодня?',
              style: TextStyle(fontSize: 16, color: Color(0xFF888888)),
              textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),

              // Смайлики
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(_moods.length, (i) {
                  final isSelected = _selected == i + 1;
                  return GestureDetector(
                    onTap: () => setState(() => _selected = i + 1),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                      color: isSelected
                      ? (_moods[i]['color'] as Color).withOpacity(0.15)
                      : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                            ? _moods[i]['color'] as Color
                            : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                          _moods[i]['emoji'],
                          style: TextStyle(
                          fontSize: isSelected ? 44 : 36,
                          ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                          _moods[i]['label'],
                          style: TextStyle(
                              fontSize: 11,
                              color: isSelected
                                ? _moods[i]['color'] as Color
                                : const Color(0xFF888888),
                              fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              const Spacer(),
              if (_selected != null) ...[
                Text(
                  'Ты выбрал: ${_moods[_selected! - 1]['emoji']} ${_moods[_selected! - 1]['label']}',
                  style: const TextStyle(fontSize: 16, color: Color(0xFF555555)),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ReasonsScreen(mood: _selected!),
                      ),
                    );
                  },
                  child: const Text('Далее →'),
                ),
              ],
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}