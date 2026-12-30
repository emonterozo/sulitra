import 'package:drift/drift.dart' hide Column;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sulitra/core/database/app_database.dart';
import 'package:sulitra/navigation.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_link.dart';
import '../home_shell.dart';

typedef _IntroPage = ({String art, String title, String message, Color skipColor});

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<_IntroPage> _pages = [
    (
      art: 'art/onboarding_play',
      title: 'Play word puzzles',
      message: 'Connect the letters to find words. Sign up free to earn points.',
      skipColor: AppColors.white,
    ),
    (
      art: 'art/onboarding_stores',
      title: 'Find partner stores',
      message: 'See stores in your area and what your points can get you.',
      skipColor: AppColors.deepTeal,
    ),
    (
      art: 'art/onboarding_rewards',
      title: 'Get real rewards',
      message: 'Show your QR code at the store, let staff scan it, and enjoy.',
      skipColor: AppColors.white,
    ),
  ];

  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final database = context.read<AppDatabase>();
    await database.appSettingsDao.saveSettings(
      AppSettingsCompanion(onboardingCompleted: Value(true)),
    );
    if (!mounted) return;
    replacePage(context, HomeShell());
  }

  Future<void> _next() async {
    if (_isLast) {
      await _finish();
      return;
    }
    _controller.nextPage(duration: const Duration(milliseconds: 280), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (index) => setState(() => _index = index),
                  itemBuilder: (context, index) => _IntroView(_pages[index]),
                ),
              ),
              _PageDots(count: _pages.length, selected: _index),
              SafeArea(
                top: false,
                minimum: const EdgeInsets.only(bottom: 20),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 26, 20, 16),
                  child: AppButton(label: _isLast ? 'Start playing' : 'Next', onPressed: _next),
                ),
              ),
            ],
          ),
          if (!_isLast)
            Positioned(
              top: 0,
              right: 26,
              child: SafeArea(
                child: AppLink(
                  label: 'Skip',
                  onTap: _finish,
                  color: _pages[_index].skipColor,
                  isUnderlined: false,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _IntroView extends StatelessWidget {
  const _IntroView(this.page);

  final _IntroPage page;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 7,
          child: SizedBox(
            width: double.infinity,
            child: ClipRect(
              child: AppArt(page.art, fit: BoxFit.cover, alignment: Alignment.bottomCenter),
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Column(
                children: [
                  Text(
                    page.title,
                    textAlign: TextAlign.center,
                    style: AppText.pageTitle.copyWith(fontSize: 32),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    page.message,
                    textAlign: TextAlign.center,
                    style: AppText.body.copyWith(fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.selected});

  final int count;
  final int selected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Page ${selected + 1} of $count',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: i == selected ? 26 : 10,
              height: 10,
              decoration: BoxDecoration(
                color: i == selected ? AppColors.teal : AppColors.softGreen,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
        ],
      ),
    );
  }
}
