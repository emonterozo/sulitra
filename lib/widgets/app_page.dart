import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_back_button.dart';

class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.children,
    this.title,
    this.header,
    this.message,
    this.background = AppColors.white,
    this.titleGap = 22,
    this.showBack = true,
    this.bottom,
    this.bottomPadding = 32,
  });

  final List<Widget> children;
  final String? title;
  final Widget? header;
  final Widget? message;
  final Color background;
  final double titleGap;
  final bool showBack;
  final Widget? bottom;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, bottomPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (showBack)
                      const Align(alignment: Alignment.centerLeft, child: AppBackButton()),
                    if (header != null) ...[const SizedBox(height: 18), header!],
                    if (title != null) ...[
                      SizedBox(height: showBack ? titleGap : 0),
                      Text(title!, style: AppText.pageTitle),
                    ],
                    if (message != null) ...[const SizedBox(height: 6), message!],
                    ...children,
                    if (bottom != null) ...[const Spacer(), const SizedBox(height: 24), bottom!],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
