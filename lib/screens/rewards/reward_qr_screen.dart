import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/qr_code_view.dart';

class RewardQrScreen extends StatelessWidget {
  const RewardQrScreen({super.key});

  static const String _rewardName = 'Three free pandesal';
  static const String _storeName = 'Kanto Bakery';
  static const String _qrData = 'SULITRA-S01K200';
  static const String _code = 'S01K200';
  static const String _expiryDate = 'January 5';
  static const String _pointsMessage = '200 points reserved, 450 left';

  @override
  Widget build(BuildContext context) {
    return AppPage(
      background: AppColors.softGreen,
      bottom: AppButton(label: 'Back to stores', height: 56, fontSize: 20, onPressed: () {}),
      children: [
        const SizedBox(height: 20),
        Text('Let staff scan this', style: AppText.hero.copyWith(fontSize: 34, height: 1.2)),
        const SizedBox(height: 18),
        _RewardTicket(
          rewardName: _rewardName,
          storeName: _storeName,
          qrData: _qrData,
          code: _code,
          expiryDate: _expiryDate,
        ),
        const SizedBox(height: 20),
        Text(
          '$_pointsMessage\nOne reward per store visit',
          textAlign: TextAlign.center,
          style: AppText.body,
        ),
      ],
    );
  }
}

class _RewardTicket extends StatelessWidget {
  const _RewardTicket({
    required this.rewardName,
    required this.storeName,
    required this.qrData,
    required this.code,
    required this.expiryDate,
  });

  final String rewardName;
  final String storeName;
  final String qrData;
  final String code;
  final String expiryDate;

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
                  rewardName,
                  style: AppText.pageTitle.copyWith(fontSize: 28, height: 1.15, letterSpacing: 0),
                ),
                const SizedBox(height: 6),
                Text(storeName, style: AppText.body.copyWith(fontSize: 18, height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 28, child: CustomPaint(painter: _TicketEdgePainter())),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
            child: Column(
              children: [
                QrCodeView(data: qrData),
                const SizedBox(height: 26),
                Text.rich(
                  TextSpan(
                    text: "Can't scan? Use code ",
                    children: [
                      TextSpan(
                        text: code,
                        style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.5),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  style: AppText.detail,
                ),
                const SizedBox(height: 2),
                Text(
                  'Works once. Expires $expiryDate.',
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
