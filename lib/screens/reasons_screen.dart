import 'package:flutter/material.dart';
import 'message_screen.dart';

class ReasonsScreen extends StatefulWidget {
  final int mood;
  const ReasonsScreen({super.key, required this.mood});

  @override
  State<ReasonsScreen> createState() => _ReasonsScreenState();
}

class _ReasonsScreenState extends State<ReasonsScreen> {
  String? _personal;
  String? _hobby;
  String? _other;

  final Map<String, List<String>> _categories = {
  'Личные причины': ['Семья', 'Друзья', 'Партнёр', 'Родственники', 'Родители', 'Сестра'],
  'Хобби': ['Искусство', 'Спорт', 'Вождение', 'Прогулка', 'Образование', 'Задачи', 'Путешествия'],
  'Другие причины': ['Здоровье', 'Забота о себе', 'Личность', 'Духовность', 'Религия'],
  };

  String? _getSelected(String category) {
  if (category == 'Личные причины') return _personal;
  if (category == 'Хобби') return _hobby;
  return _other;
  }

  void _setSelected(String category, String value) {
  setState(() {
  if (category == 'Личные причины') _personal = value;
  else if (category == 'Хобби') _hobby = value;
  else _other = value;
  });
  }

  bool get _canProceed =>
  _personal != null && _hobby != null && _other != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text(
                'Что повлияло на твоё настроение?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C2C2C),
                ),
              ),
              const SizedBox(height: 8),
                const Text(
                'Выбери по одному варианту из каждой категории',
                style: TextStyle(fontSize: 14, color: Color(0xFF888888)),
              ),
              const SizedBox(height: 28),

              ..._categories.entries.map((entry) {
                return _buildCategory(entry.key, entry.value);
              }),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _canProceed
                  ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MessageScreen(
                          mood: widget.mood,
                          personal: _personal!,
                          hobby: _hobby!,
                          other: _other!,
                        ),
                      ),
                    );
                  }
                  : null,
                  child: const Text('Готово →'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategory(String title, List<String> options) {
    final selected = _getSelected(title);
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF7C5CBF),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: options.map((opt) {
              final isSelected = selected == opt;
              return GestureDetector(
                onTap: () => _setSelected(title, opt),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                    ? const Color(0xFF7C5CBF)
                    : const Color(0xFFEDE8F8),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    opt,
                    style: TextStyle(
                      color: isSelected ? Colors.white : const Color(0xFF7C5CBF),
                      fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}