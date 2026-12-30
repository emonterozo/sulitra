import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/menu_card.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const _topics = [
    HelpTopicTile(
      question: "A store won't accept my reward",
      answer:
          "Show the short code under your QR. If it still doesn't work, "
          "email us and we'll return your points.",
      isOpenAtStart: true,
    ),
    HelpTopicTile(
      question: 'My points are missing',
      answer:
          'Check Points first. Points for a reward are held until you use it '
          'or it expires.',
    ),
    HelpTopicTile(
      question: "I didn't get my code",
      answer:
          'Wait a minute, then tap Resend. Check that your number or email is '
          'right.',
    ),
    HelpTopicTile(
      question: 'How do I use a reward?',
      answer: 'Open Rewards, tap Show QR, and let the staff scan it.',
    ),
    HelpTopicTile(
      question: 'Why did I stop earning points?',
      answer:
          'Each day, 5 new levels and the daily puzzle give points. After '
          'that you can keep playing for fun. Points start again at midnight.',
    ),
  ];
  static const String _supportEmail = 'help@sulitra.example';

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Help',
      titleGap: 18,
      background: AppColors.warmCream,
      children: [
        const SizedBox(height: 16),
        MenuCard(children: _topics),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Still need help?', style: AppText.section),
              const SizedBox(height: 2),
              const Text('Email us and include the store name.', style: AppText.body),
              const SizedBox(height: 14),
              AppButton(label: 'Email $_supportEmail', height: 52, fontSize: 17, onPressed: () {}),
            ],
          ),
        ),
      ],
    );
  }
}

class HelpTopicTile extends StatefulWidget {
  const HelpTopicTile({
    super.key,
    required this.question,
    required this.answer,
    this.isOpenAtStart = false,
  });

  final String question;
  final String answer;
  final bool isOpenAtStart;

  @override
  State<HelpTopicTile> createState() => _HelpTopicTileState();
}

class _HelpTopicTileState extends State<HelpTopicTile> {
  late bool _isOpen = widget.isOpenAtStart;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      expanded: _isOpen,
      child: InkWell(
        onTap: () => setState(() => _isOpen = !_isOpen),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 60),
                child: Row(
                  children: [
                    Expanded(child: Text(widget.question, style: AppText.bodyBold)),
                    const SizedBox(width: 12),
                    ExcludeSemantics(
                      child: Text(
                        _isOpen ? '\u2212' : '+',
                        style: AppText.sheetTitle.copyWith(height: 1, color: AppColors.teal),
                      ),
                    ),
                  ],
                ),
              ),
              if (_isOpen)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(widget.answer, style: AppText.body),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
