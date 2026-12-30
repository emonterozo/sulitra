import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'letter_tile.dart';

class CodeInput extends StatefulWidget {
  const CodeInput({
    super.key,
    required this.controller,
    required this.hasError,
    required this.onChanged,
  });

  static const length = 6;

  final TextEditingController controller;
  final bool hasError;
  final ValueChanged<String> onChanged;

  @override
  State<CodeInput> createState() => _CodeInputState();
}

class _CodeInputState extends State<CodeInput> {
  Color _borderColor(String code, int index) {
    if (widget.hasError) return AppColors.danger;
    if (index == code.length) return AppColors.teal;
    return index < code.length ? AppColors.gold : AppColors.softGreen;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: Stack(
        children: [
          ExcludeSemantics(
            child: ValueListenableBuilder(
              valueListenable: widget.controller,
              builder: (context, value, _) {
                final code = value.text;
                return Row(
                  spacing: 8,
                  children: [
                    for (var i = 0; i < CodeInput.length; i++)
                      Expanded(
                        child: LetterTile(
                          i < code.length ? code[i] : '',
                          size: 62,
                          fontSize: 29,
                          radius: 15,
                          color: i < code.length ? AppColors.gold : AppColors.warmCream,
                          borderColor: _borderColor(code, i),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          Positioned.fill(
            child: Semantics(
              label: '${CodeInput.length}-digit code',
              child: TextField(
                controller: widget.controller,
                onChanged: widget.onChanged,
                autofocus: true,
                expands: true,
                maxLines: null,
                showCursor: false,
                enableInteractiveSelection: false,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(CodeInput.length),
                ],
                style: const TextStyle(color: Colors.transparent, fontSize: 1),
                decoration: const InputDecoration(border: InputBorder.none),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
