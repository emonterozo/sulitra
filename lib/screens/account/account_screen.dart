import 'package:material_ui/material_ui.dart';

import 'guest_account_screen.dart';
import 'member_account_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  static const bool _isGuest = true;

  @override
  Widget build(BuildContext context) {
    return _isGuest ? const GuestAccountScreen() : const MemberAccountScreen();
  }
}
