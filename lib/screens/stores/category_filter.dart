import 'package:material_ui/material_ui.dart';

import '../../data/models.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({super.key, required this.selected, required this.onSelected});

  final StoreCategory? selected;
  final ValueChanged<StoreCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        spacing: 8,
        children: [
          for (final category in [null, ...StoreCategory.values])
            _CategoryChip(
              label: category?.label ?? 'All',
              isSelected: category == selected,
              onTap: () => onSelected(category),
            ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.isSelected, required this.onTap});

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected ? AppColors.deepTeal : AppColors.warmCream,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Container(
            height: 44,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              label,
              style: AppText.label.copyWith(
                color: isSelected ? AppColors.white : AppColors.deepTeal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
