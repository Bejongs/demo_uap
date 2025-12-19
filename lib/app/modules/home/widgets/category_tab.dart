import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryTab extends StatelessWidget {
  final RxString selected;
  final List<String> categories;
  final Function(String) onChanged;

  const CategoryTab({
    super.key,
    required this.selected,
    required this.categories,
    required this.onChanged,
  });

  String label(String key) {
    switch (key) {
      case 'dimsum':
        return 'Dimsum';
      case 'snack':
        return 'Snack';
      case 'best':
        return 'Best Seller';
      default:
        return 'Semua';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          return Obx(() {
            final isActive = selected.value == categories[i];
            return GestureDetector(
              onTap: () => onChanged(categories[i]),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? Colors.red : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  label(categories[i]),
                  style: TextStyle(
                    color: isActive ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }
}
