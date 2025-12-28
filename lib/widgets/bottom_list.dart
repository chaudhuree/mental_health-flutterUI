import 'package:flutter/material.dart';

class BottomListWidget extends StatefulWidget {
  const BottomListWidget({super.key});

  @override
  State<BottomListWidget> createState() => _BottomListWidgetState();
}

class _BottomListWidgetState extends State<BottomListWidget> {
  final List<ExerciseItem> _exercises = [
    ExerciseItem(
      icon: Icons.favorite,
      iconColor: Colors.white,
      bgColor: Colors.orange,
      title: 'Speaking skills',
      subtitle: '16 Exercises',
    ),
    ExerciseItem(
      icon: Icons.person,
      iconColor: Colors.white,
      bgColor: Colors.blue,
      title: 'Reading speed',
      subtitle: '8 Exercises',
    ),
    ExerciseItem(
      icon: Icons.edit,
      iconColor: Colors.white,
      bgColor: Colors.pink,
      title: 'Writing skills',
      subtitle: '12 Exercises',
    ),
    ExerciseItem(
      icon: Icons.book,
      iconColor: Colors.white,
      bgColor: Colors.green,
      title: 'Memory Powers',
      subtitle: '4 Exercises',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          children: [
            _header(),

            // Scrollable list
            Expanded(
              child: ListView.builder(
                itemCount: _exercises.length,
                itemBuilder: (context, index) {
                  final item = _exercises[index]; // get item based on index and pass to exerciseCard

                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == _exercises.length - 1 ? 0 : 16, // no padding for last item
                    ),
                    child: _exerciseCard(
                      icon: item.icon,
                      iconColor: item.iconColor,
                      bgColor: item.bgColor,
                      title: item.title,
                      subtitle: item.subtitle,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Exercises',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          Icon(Icons.more_horiz),
        ],
      ),
    );
  }

  Widget _exerciseCard({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}

/// Model class
class ExerciseItem {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String title;
  final String subtitle;

  ExerciseItem({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.title,
    required this.subtitle,
  });
}
