import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_link.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.error,
    this.hasError = false,
    this.isValid = false,
    this.isPassword = false,
    this.keyboardType,
    this.autofillHints,
    this.inputFormatters,
    this.onChanged,
    this.textInputAction = TextInputAction.next,
    this.height = 52,
    this.fontSize = 17,
    this.fontWeight = FontWeight.w500,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? error;
  final bool hasError;
  final bool isValid;
  final bool isPassword;
  final TextInputType? keyboardType;
  final List<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final TextInputAction textInputAction;
  final double height;
  final double fontSize;
  final FontWeight fontWeight;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _isHidden = true;

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.height > 56 ? 16 : 14),
      borderSide: BorderSide(color: color, width: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showsError = widget.hasError || widget.error != null;
    final idleColor = showsError
        ? AppColors.danger
        : widget.isValid
        ? AppColors.teal
        : AppColors.softGreen;
    final textStyle = AppText.body.copyWith(
      fontFamily: AppText.fontFamily,
      fontSize: widget.fontSize,
      fontWeight: widget.fontWeight,
      height: 1.25,
      color: AppColors.deepTeal,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(child: Text(widget.label, style: AppText.label)),
        const SizedBox(height: 5),
        Semantics(
          label: widget.label,
          child: TextField(
            controller: widget.controller,
            obscureText: widget.isPassword && _isHidden,
            keyboardType: widget.keyboardType,
            autofillHints: widget.autofillHints,
            inputFormatters: widget.inputFormatters,
            onChanged: widget.onChanged,
            textInputAction: widget.textInputAction,
            autocorrect: !widget.isPassword,
            enableSuggestions: !widget.isPassword,
            style: textStyle,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: textStyle.copyWith(color: AppColors.hintText),
              filled: true,
              fillColor: AppColors.white,
              isDense: true,
              constraints: BoxConstraints(minHeight: widget.height),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14,
                vertical: (widget.height - widget.fontSize * 1.25) / 2,
              ),
              enabledBorder: _border(idleColor),
              focusedBorder: _border(showsError ? AppColors.danger : AppColors.teal),
              suffixIconConstraints: const BoxConstraints(minHeight: 44),
              suffixIcon: widget.isPassword
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: AppLink(
                        label: _isHidden ? 'Show' : 'Hide',
                        fontSize: 16,
                        isUnderlined: false,
                        onTap: () => setState(() => _isHidden = !_isHidden),
                      ),
                    )
                  : null,
            ),
          ),
        ),
        if (widget.error != null) FieldError(widget.error!),
      ],
    );
  }
}

class FieldError extends StatelessWidget {
  const FieldError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(message, style: AppText.label.copyWith(color: AppColors.danger)),
      ),
    );
  }
}
