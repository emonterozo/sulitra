import 'package:material_ui/material_ui.dart';

import '../../widgets/mobile_number_page.dart';
import '../../widgets/reward_summary_card.dart';

class VerifyMobileScreen extends StatefulWidget {
  const VerifyMobileScreen({super.key});

  @override
  State<VerifyMobileScreen> createState() => _VerifyMobileScreenState();
}

class _VerifyMobileScreenState extends State<VerifyMobileScreen> {
  static const String? _error = null;

  final _mobile = TextEditingController();

  @override
  void dispose() {
    _mobile.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MobileNumberPage(
      mobileController: _mobile,
      error: _error,
      onSubmit: () {},
      rewardCard: const RewardSummaryCard(
        rewardName: 'Three free pandesal',
        detail: 'Reserved for you at Kanto Bakery',
      ),
    );
  }
}
