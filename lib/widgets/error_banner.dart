import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_link.dart';

class ErrorBanner extends StatelessWidget {
  const ErrorBanner({super.key, required this.message, this.linkLabel, this.onLinkTap});

  final String message;
  final String? linkLabel;
  final VoidCallback? onLinkTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.dangerSurface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message, style: AppText.label.copyWith(color: AppColors.dangerText)),
            if (linkLabel != null && onLinkTap != null)
              AppLink(
                label: linkLabel!,
                onTap: onLinkTap!,
                color: AppColors.dangerText,
                fontSize: 16,
                height: 32,
              ),
          ],
        ),
      ),
    );
  }
}
