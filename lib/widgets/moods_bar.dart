import 'package:flutter/material.dart';
class MoodsBar extends StatefulWidget {
  const MoodsBar({super.key});

  @override
  State<MoodsBar> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodsBar> {
  int selectedIndex = 2;

  final List<Map<String, String>> moods = [
    {'emoji': '😔', 'label': 'Badly'},
    {'emoji': '😊', 'label': 'Fine'},
    {'emoji': '😁', 'label': 'Well'},
    {'emoji': '😀', 'label': 'Excellent'},
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(moods.length, (index) {
        final isSelected = selectedIndex == index;

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex = index;
            });
          },
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.blue[400]
                      : Colors.blue[600],
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    )
                  ]
                      : [],
                ),
                alignment: Alignment.center,
                child: Text(
                  moods[index]['emoji']!,
                  style: TextStyle(fontSize: 28),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                moods[index]['label']!,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight:
                  isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

