import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/message_page.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return MessagePage(
      art: 'art/offline_cloud',
      word: 'OFFLINE',
      title: 'No internet connection',
      message:
          'Check your Wi-Fi or mobile data, then try again. '
          'Your points are safe.',
      buttonLabel: 'Try again',
      onPressed: onRetry,
      background: AppColors.white,
    );
  }
}
