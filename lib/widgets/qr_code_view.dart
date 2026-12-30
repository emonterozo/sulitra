import 'package:material_ui/material_ui.dart';
import 'package:qr/qr.dart';

import '../theme/app_colors.dart';

class QrCodeView extends StatefulWidget {
  const QrCodeView({
    super.key,
    required this.data,
    this.size = 200,
    this.color = AppColors.deepTeal,
  });

  final String data;
  final double size;
  final Color color;

  @override
  State<QrCodeView> createState() => _QrCodeViewState();
}

class _QrCodeViewState extends State<QrCodeView> {
  late QrImage _image = _encode();

  QrImage _encode() {
    return QrImage(
      QrCode(
        payload: QrPayload.fromString(widget.data),
        errorCorrectLevel: QrErrorCorrectLevel.medium,
      ),
    );
  }

  @override
  void didUpdateWidget(QrCodeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data != widget.data) _image = _encode();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: 'QR code for this reward',
      child: CustomPaint(size: Size.square(widget.size), painter: _QrPainter(_image, widget.color)),
    );
  }
}

class _QrPainter extends CustomPainter {
  const _QrPainter(this.image, this.color);

  final QrImage image;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / image.moduleCount;
    final path = Path();
    for (var row = 0; row < image.moduleCount; row++) {
      for (var column = 0; column < image.moduleCount; column++) {
        if (image.isDark(row, column)) {
          path.addRect(Rect.fromLTWH(column * cell, row * cell, cell, cell));
        }
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..isAntiAlias = false,
    );
  }

  @override
  bool shouldRepaint(_QrPainter oldDelegate) {
    return oldDelegate.image != image || oldDelegate.color != color;
  }
}
