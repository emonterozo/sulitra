import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';

class LevelCard extends StatelessWidget {
  const LevelCard({
    super.key,
    required this.level,
    required this.wordCount,
    required this.points,
    this.message,
    required this.onPlay,
    required this.onSignUp,
  });

  final int level;
  final int wordCount;
  final int points;
  final String? message;
  final VoidCallback onPlay;
  final VoidCallback onSignUp;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      decoration: BoxDecoration(color: AppColors.deepTeal, borderRadius: BorderRadius.circular(26)),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Level',
                      style: AppText.section.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '$level',
                        style: AppText.hero.copyWith(
                          fontSize: 50,
                          height: 1.05,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        points > 0 ? '$wordCount words, $points pts' : '$wordCount words',
                        style: AppText.body.copyWith(color: AppColors.softGreen),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const AppArt('art/play_tile', width: 155, height: 136),
            ],
          ),
          const SizedBox(height: 16),
          AppButton(label: 'Play', onPressed: onPlay, style: AppButtonStyle.light, fontSize: 20),
          const SizedBox(height: 10),
          if (message != null)
            Text(
              message!,
              textAlign: TextAlign.center,
              style: AppText.small.copyWith(color: AppColors.softGreen),
            )
          else
            _SignUpPrompt(onTap: onSignUp),
        ],
      ),
    );
  }
}

class _SignUpPrompt extends StatelessWidget {
  const _SignUpPrompt({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Text.rich(
        const TextSpan(
          text: 'Sign up',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.w700,
            decoration: TextDecoration.underline,
            decorationColor: AppColors.white,
          ),
          children: [
            TextSpan(
              text: ' to earn points for rewards',
              style: TextStyle(
                color: AppColors.softGreen,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
        style: AppText.small,
      ),
    );
  }
}
