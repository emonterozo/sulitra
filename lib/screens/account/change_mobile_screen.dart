import 'package:material_ui/material_ui.dart';

import '../../widgets/mobile_number_page.dart';

class ChangeMobileScreen extends StatefulWidget {
  const ChangeMobileScreen({super.key});

  @override
  State<ChangeMobileScreen> createState() => _ChangeMobileScreenState();
}

class _ChangeMobileScreenState extends State<ChangeMobileScreen> {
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
      currentMobile: '0900 000 0000',
      mobileController: _mobile,
      error: _error,
      onSubmit: () {},
    );
  }
}
