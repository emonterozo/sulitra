import 'package:material_ui/material_ui.dart';

abstract final class AppText {
  static const fontFamily = 'PlusJakartaSans';

  static const hero = TextStyle(
    fontSize: 36,
    height: 1.15,
    fontWeight: FontWeight.w800,
    letterSpacing: -1,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const pageTitle = TextStyle(
    fontSize: 30,
    height: 1.2,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const sheetTitle = TextStyle(
    fontSize: 26,
    height: 1.2,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const section = TextStyle(
    fontSize: 20,
    height: 1.25,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const cardTitle = TextStyle(
    fontSize: 18,
    height: 1.3,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const body = TextStyle(
    fontSize: 17,
    height: 1.45,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const bodyBold = TextStyle(
    fontSize: 17,
    height: 1.4,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const label = TextStyle(
    fontSize: 16,
    height: 1.4,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const detail = TextStyle(
    fontSize: 16,
    height: 1.4,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const small = TextStyle(
    fontSize: 15,
    height: 1.35,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const smallBold = TextStyle(
    fontSize: 15,
    height: 1.35,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );
}
