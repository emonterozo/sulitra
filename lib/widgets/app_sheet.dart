import 'package:material_ui/material_ui.dart';

import '../theme/app_text.dart';

Future<T?> showAppSheet<T>(BuildContext context, Widget child) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => child,
  );
}

void closeSheet(BuildContext context) => Navigator.of(context).maybePop();

class AppSheet extends StatelessWidget {
  const AppSheet({
    super.key,
    this.title,
    required this.children,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
  });

  final String? title;
  final List<Widget> children;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 26, 20, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: crossAxisAlignment,
          children: [
            if (title != null) Text(title!, style: AppText.sheetTitle),
            ...children,
          ],
        ),
      ),
    );
  }
}
