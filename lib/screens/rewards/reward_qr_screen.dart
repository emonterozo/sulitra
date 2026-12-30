import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_link.dart';
import '../../widgets/app_page.dart';
import '../../widgets/qr_code_view.dart';
import 'reward_used_screen.dart';

class RewardQrScreen extends StatelessWidget {
  const RewardQrScreen({super.key, required this.claimed});

  static const _visitRule = 'One reward per store visit';

  final ClaimedReward claimed;

  void _simulateScan(BuildContext context) {
    AppStateScope.read(context).markUsed(claimed);
    openPageFromHome(context, RewardUsedScreen(claimed: claimed));
  }

  @override
  Widget build(BuildContext context) {
    final points = AppStateScope.of(context).points;

    return AppPage(
      background: AppColors.softGreen,
      bottom: AppButton(
        label: 'Back to stores',
        height: 56,
        fontSize: 20,
        onPressed: () => goToTab(context, AppTab.stores),
      ),
      children: [
        const SizedBox(height: 20),
        Text('Let staff scan this', style: AppText.hero.copyWith(fontSize: 34, height: 1.2)),
        const SizedBox(height: 18),
        _RewardTicket(claimed: claimed),
        const SizedBox(height: 20),
        Text(
          claimed.isPromo
              ? 'Free promo, no points used\n$_visitRule'
              : '${claimed.reward.points} points reserved, $points left\n'
                    '$_visitRule',
          textAlign: TextAlign.center,
          style: AppText.body,
        ),
        if (SampleData.showDemoNotes)
          Center(
            child: AppLink(
              label: 'Demo only: see what happens after the scan',
              fontSize: 15,
              color: AppColors.deepTeal,
              onTap: () => _simulateScan(context),
            ),
          ),
      ],
    );
  }
}

class _RewardTicket extends StatelessWidget {
  const _RewardTicket({required this.claimed});

  final ClaimedReward claimed;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(28)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  claimed.reward.name,
                  style: AppText.pageTitle.copyWith(fontSize: 28, height: 1.15, letterSpacing: 0),
                ),
                const SizedBox(height: 6),
                Text(claimed.storeName, style: AppText.body.copyWith(fontSize: 18, height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 28, child: CustomPaint(painter: _TicketEdgePainter())),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
            child: Column(
              children: [
                QrCodeView(data: claimed.qrData),
                const SizedBox(height: 26),
                Text.rich(
                  TextSpan(
                    text: "Can't scan? Use code ",
                    children: [
                      TextSpan(
                        text: claimed.code,
                        style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.5),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  style: AppText.detail,
                ),
                const SizedBox(height: 2),
                Text(
                  'Works once. Expires ${claimed.date}.',
                  textAlign: TextAlign.center,
                  style: AppText.detail,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketEdgePainter extends CustomPainter {
  const _TicketEdgePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final notch = Paint()..color = AppColors.softGreen;
    final middle = size.height / 2;
    canvas.drawCircle(Offset(0, middle), middle, notch);
    canvas.drawCircle(Offset(size.width, middle), middle, notch);

    final dash = Paint()
      ..color = AppColors.softGreen
      ..strokeWidth = 3;
    for (var x = 24.0; x < size.width - 24; x += 9) {
      canvas.drawLine(Offset(x, middle), Offset(x + 6, middle), dash);
    }
  }

  @override
  bool shouldRepaint(_TicketEdgePainter oldDelegate) => false;
}
