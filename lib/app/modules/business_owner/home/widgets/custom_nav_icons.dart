import 'package:flutter/material.dart';

// Home Icon - House
class HomeNavIcon extends StatelessWidget {
  final Color color;
  final double size;

  const HomeNavIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: HomeIconPainter(color: color),
    );
  }
}

class HomeIconPainter extends CustomPainter {
  final Color color;

  HomeIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    
    // House roof
    path.moveTo(size.width * 0.125, size.height * 0.5);
    path.lineTo(size.width * 0.5, size.height * 0.167);
    path.lineTo(size.width * 0.875, size.height * 0.5);
    
    // House body
    path.moveTo(size.width * 0.208, size.height * 0.458);
    path.lineTo(size.width * 0.208, size.height * 0.833);
    path.lineTo(size.width * 0.792, size.height * 0.833);
    path.lineTo(size.width * 0.792, size.height * 0.458);
    
    // Door
    path.moveTo(size.width * 0.417, size.height * 0.833);
    path.lineTo(size.width * 0.417, size.height * 0.583);
    path.lineTo(size.width * 0.583, size.height * 0.583);
    path.lineTo(size.width * 0.583, size.height * 0.833);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(HomeIconPainter oldDelegate) => oldDelegate.color != color;
}

// Payment Icon - Credit Card
class PaymentNavIcon extends StatelessWidget {
  final Color color;
  final double size;

  const PaymentNavIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: PaymentIconPainter(color: color),
    );
  }
}

class PaymentIconPainter extends CustomPainter {
  final Color color;

  PaymentIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Card rectangle
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.083,
        size.height * 0.25,
        size.width * 0.833,
        size.height * 0.5,
      ),
      Radius.circular(size.width * 0.042),
    );
    canvas.drawRRect(rect, paint);

    // Magnetic stripe
    final stripePath = Path();
    stripePath.moveTo(size.width * 0.083, size.height * 0.417);
    stripePath.lineTo(size.width * 0.917, size.height * 0.417);
    canvas.drawPath(stripePath, paint);
  }

  @override
  bool shouldRepaint(PaymentIconPainter oldDelegate) => oldDelegate.color != color;
}

// Inbox Icon - Message Bubble
class InboxNavIcon extends StatelessWidget {
  final Color color;
  final double size;

  const InboxNavIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: InboxIconPainter(color: color),
    );
  }
}

class InboxIconPainter extends CustomPainter {
  final Color color;

  InboxIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    
    // Message bubble body
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.083,
          size.height * 0.167,
          size.width * 0.833,
          size.height * 0.583,
        ),
        Radius.circular(size.width * 0.083),
      ),
    );

    // Message bubble tail
    path.moveTo(size.width * 0.292, size.height * 0.75);
    path.lineTo(size.width * 0.167, size.height * 0.875);
    path.lineTo(size.width * 0.292, size.height * 0.75);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(InboxIconPainter oldDelegate) => oldDelegate.color != color;
}

// Profile Icon - Person
class ProfileNavIcon extends StatelessWidget {
  final Color color;
  final double size;

  const ProfileNavIcon({
    super.key,
    required this.color,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: ProfileIconPainter(color: color),
    );
  }
}

class ProfileIconPainter extends CustomPainter {
  final Color color;

  ProfileIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Head circle
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.292),
      size.width * 0.125,
      paint,
    );

    // Body path
    final path = Path();
    path.moveTo(size.width * 0.208, size.height * 0.833);
    path.quadraticBezierTo(
      size.width * 0.208,
      size.height * 0.583,
      size.width * 0.5,
      size.height * 0.583,
    );
    path.quadraticBezierTo(
      size.width * 0.792,
      size.height * 0.583,
      size.width * 0.792,
      size.height * 0.833,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(ProfileIconPainter oldDelegate) => oldDelegate.color != color;
}
