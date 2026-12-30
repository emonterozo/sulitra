import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_icon.dart';

class StoreSearchField extends StatelessWidget {
  const StoreSearchField({super.key, required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final style = AppText.body.copyWith(
      fontFamily: AppText.fontFamily,
      height: 1.25,
      color: AppColors.deepTeal,
    );
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    );

    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: style,
      decoration: InputDecoration(
        hintText: 'Search stores or rewards',
        hintStyle: style.copyWith(color: AppColors.greyText),
        filled: true,
        fillColor: AppColors.warmCream,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 13),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: AppColors.teal, width: 2),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 46),
        prefixIcon: const Center(
          widthFactor: 1,
          heightFactor: 1,
          child: AppIcon('search', size: 22),
        ),
      ),
    );
  }
}
