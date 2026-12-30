import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class AppArt extends StatelessWidget {
  const AppArt(
    this.name, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.label,
  });

  final String name;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/$name.svg',
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      semanticsLabel: label,
      excludeFromSemantics: label == null,
    );
  }
}
