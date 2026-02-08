import 'package:flutter/material.dart';

class MenuCategoryRow extends StatefulWidget {
  final Function(String) onChanged;

  const MenuCategoryRow({super.key, required this.onChanged});

  @override
  State<MenuCategoryRow> createState() => _MenuCategoryRowState();
}

class _MenuCategoryRowState extends State<MenuCategoryRow> {
  int selectedIndex = 0;

  final categories = ['all', 'Meals', 'Beverages','Snack'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: List.generate(categories.length, (index) {
          final isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() => selectedIndex = index);
              widget.onChanged(categories[index]);
            },
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? Colors.blue : Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                categories[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
