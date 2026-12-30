import 'package:material_ui/material_ui.dart';

import 'app_button.dart';

class SignUpButton extends StatelessWidget {
  const SignUpButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: 'Sign up',
      height: 44,
      fontSize: 17,
      radius: 14,
      isExpanded: false,
      onPressed: onPressed,
    );
  }
}
