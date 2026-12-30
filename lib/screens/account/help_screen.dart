import 'package:material_ui/material_ui.dart';

import '../../data/models.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/menu_card.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int? _openIndex = 0;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Help',
      titleGap: 18,
      background: AppColors.warmCream,
      children: [
        const SizedBox(height: 16),
        MenuCard(
          children: [
            for (final (index, topic) in SampleData.helpTopics.indexed)
              _HelpTopicTile(
                topic: topic,
                isOpen: index == _openIndex,
                onTap: () => setState(() => _openIndex = index == _openIndex ? null : index),
              ),
          ],
        ),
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
              AppButton(
                label: 'Email ${SampleData.supportEmail}',
                height: 52,
                fontSize: 17,
                onPressed: () =>
                    openLink(context, Uri(scheme: 'mailto', path: SampleData.supportEmail)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HelpTopicTile extends StatelessWidget {
  const _HelpTopicTile({required this.topic, required this.isOpen, required this.onTap});

  final HelpTopic topic;
  final bool isOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      expanded: isOpen,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 60),
                child: Row(
                  children: [
                    Expanded(child: Text(topic.question, style: AppText.bodyBold)),
                    const SizedBox(width: 12),
                    ExcludeSemantics(
                      child: Text(
                        isOpen ? '\u2212' : '+',
                        style: AppText.sheetTitle.copyWith(height: 1, color: AppColors.teal),
                      ),
                    ),
                  ],
                ),
              ),
              if (isOpen)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(topic.answer, style: AppText.body),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
