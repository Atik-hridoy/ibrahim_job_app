import 'package:flutter/material.dart';

// CircleCheck Icon - for Application Approved
class CircleCheckIcon extends StatelessWidget {
  final Color color;
  final double size;

  const CircleCheckIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: CircleCheckPainter(color: color),
    );
  }
}

class CircleCheckPainter extends CustomPainter {
  final Color color;

  CircleCheckPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Circle
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2 - 1,
      paint,
    );

    // Check mark
    final checkPath = Path();
    checkPath.moveTo(size.width * 0.3, size.height * 0.5);
    checkPath.lineTo(size.width * 0.45, size.height * 0.65);
    checkPath.lineTo(size.width * 0.7, size.height * 0.35);
    canvas.drawPath(checkPath, paint);
  }

  @override
  bool shouldRepaint(CircleCheckPainter oldDelegate) => oldDelegate.color != color;
}

// MessageCircle Icon - for New Message
class MessageCircleIcon extends StatelessWidget {
  final Color color;
  final double size;

  const MessageCircleIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: MessageCirclePainter(color: color),
    );
  }
}

class MessageCirclePainter extends CustomPainter {
  final Color color;

  MessageCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    
    // Message bubble path
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.08,
          size.height * 0.08,
          size.width * 0.84,
          size.height * 0.67,
        ),
        Radius.circular(size.width * 0.15),
      ),
    );

    // Tail
    path.moveTo(size.width * 0.3, size.height * 0.75);
    path.lineTo(size.width * 0.15, size.height * 0.92);
    path.lineTo(size.width * 0.35, size.height * 0.75);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(MessageCirclePainter oldDelegate) => oldDelegate.color != color;
}

// DollarSign Icon - for Payment Received
class DollarSignIcon extends StatelessWidget {
  final Color color;
  final double size;

  const DollarSignIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: DollarSignPainter(color: color),
    );
  }
}

class DollarSignPainter extends CustomPainter {
  final Color color;

  DollarSignPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Vertical line
    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.08),
      Offset(size.width * 0.5, size.height * 0.92),
      paint,
    );

    // S shape
    final sPath = Path();
    sPath.moveTo(size.width * 0.7, size.height * 0.25);
    sPath.cubicTo(
      size.width * 0.7, size.height * 0.15,
      size.width * 0.3, size.height * 0.15,
      size.width * 0.3, size.height * 0.35,
    );
    sPath.cubicTo(
      size.width * 0.3, size.height * 0.45,
      size.width * 0.7, size.height * 0.45,
      size.width * 0.7, size.height * 0.55,
    );
    sPath.cubicTo(
      size.width * 0.7, size.height * 0.65,
      size.width * 0.3, size.height * 0.65,
      size.width * 0.3, size.height * 0.85,
    );
    sPath.cubicTo(
      size.width * 0.3, size.height * 0.85,
      size.width * 0.3, size.height * 0.75,
      size.width * 0.3, size.height * 0.75,
    );

    canvas.drawPath(sPath, paint);
  }

  @override
  bool shouldRepaint(DollarSignPainter oldDelegate) => oldDelegate.color != color;
}

// Clock Icon - for Shift Reminder
class ClockIcon extends StatelessWidget {
  final Color color;
  final double size;

  const ClockIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: ClockPainter(color: color),
    );
  }
}

class ClockPainter extends CustomPainter {
  final Color color;

  ClockPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Circle
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2 - 1,
      paint,
    );

    // Hour hand (pointing to 3)
    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.5),
      Offset(size.width * 0.5, size.height * 0.3),
      paint,
    );

    // Minute hand (pointing to 12)
    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.5),
      Offset(size.width * 0.65, size.height * 0.5),
      paint,
    );
  }

  @override
  bool shouldRepaint(ClockPainter oldDelegate) => oldDelegate.color != color;
}

// Briefcase Icon - for New Job Match
class BriefcaseIcon extends StatelessWidget {
  final Color color;
  final double size;

  const BriefcaseIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: BriefcasePainter(color: color),
    );
  }
}

class BriefcasePainter extends CustomPainter {
  final Color color;

  BriefcasePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Main briefcase body
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.08,
        size.height * 0.33,
        size.width * 0.84,
        size.height * 0.58,
      ),
      Radius.circular(size.width * 0.08),
    );
    canvas.drawRRect(rect, paint);

    // Handle on top
    final handlePath = Path();
    handlePath.moveTo(size.width * 0.33, size.height * 0.33);
    handlePath.lineTo(size.width * 0.33, size.height * 0.25);
    handlePath.cubicTo(
      size.width * 0.33, size.height * 0.17,
      size.width * 0.67, size.height * 0.17,
      size.width * 0.67, size.height * 0.25,
    );
    handlePath.lineTo(size.width * 0.67, size.height * 0.33);
    canvas.drawPath(handlePath, paint);
  }

  @override
  bool shouldRepaint(BriefcasePainter oldDelegate) => oldDelegate.color != color;
}
