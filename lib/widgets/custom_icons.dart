import 'package:material_ui/material_ui.dart';

class CustomIcons {
  static Widget quadrilateral({double size = 20, Color? color}) {
    return Builder(
      builder: (context) {
        final iconColor = color ?? Theme.of(context).colorScheme.primary;
        return Container(
          width: size,
          height: size * 0.72,
          decoration: BoxDecoration(
            border: Border.all(color: iconColor, width: 1.8),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      },
    );
  }

  static Widget circular({double size = 20, Color? color}) {
    return Builder(
      builder: (context) {
        final iconColor = color ?? Theme.of(context).colorScheme.primary;
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: iconColor, width: 1.8),
          ),
        );
      },
    );
  }

  static Widget triangular({double size = 20, Color? color}) {
    return Builder(
      builder: (context) {
        final iconColor = color ?? Theme.of(context).colorScheme.primary;
        return CustomPaint(
          size: Size(size, size * 0.9),
          painter: _TrianglePainter(color: iconColor),
        );
      },
    );
  }

  static Widget landArea({double size = 20, Color? color}) {
    return Builder(
      builder: (context) {
        final iconColor = color ?? Theme.of(context).colorScheme.primary;
        return Icon(Icons.square_foot_outlined, size: size, color: iconColor);
      },
    );
  }

  static Widget linearUnits({double size = 20, Color? color}) {
    return Builder(
      builder: (context) {
        final iconColor = color ?? Theme.of(context).colorScheme.primary;
        return CustomPaint(
          size: Size(size, size * 0.8),
          painter: _LinearUnitsPainter(color: iconColor),
        );
      },
    );
  }

  static Widget unitCustomization({double size = 20, Color? color}) {
    return Builder(
      builder: (context) {
        final iconColor = color ?? Theme.of(context).colorScheme.primary;
        return Icon(Icons.tune_outlined, size: size, color: iconColor);
      },
    );
  }
}

class _LinearUnitsPainter extends CustomPainter {
  final Color color;
  _LinearUnitsPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final centerY = size.height / 2;
    final bodyRadius = size.height * 0.36;
    final center = Offset(bodyRadius + 1.5, centerY);

    // Outer circle
    canvas.drawCircle(center, bodyRadius, strokePaint);

    // Inner dot
    canvas.drawCircle(center, bodyRadius * 0.35, fillPaint);

    // Extension lines
    final startX = center.dx + bodyRadius + 1.8;
    final endX = size.width;
    final spacing = bodyRadius * 0.5;

    // Top line
    canvas.drawLine(
      Offset(startX, centerY - spacing),
      Offset(endX - 2, centerY - spacing),
      strokePaint,
    );

    // Middle line
    canvas.drawLine(
      Offset(startX, centerY),
      Offset(endX, centerY),
      strokePaint,
    );

    // Bottom line
    canvas.drawLine(
      Offset(startX, centerY + spacing),
      Offset(endX - 2, centerY + spacing),
      strokePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
