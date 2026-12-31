import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ExtinguisherPartsScreen extends StatelessWidget {
  const ExtinguisherPartsScreen({super.key});

  static const _parts = <(int, String, String, IconData)>[
    (
      1,
      'Discharge Lever',
      'Squeeze this top lever downward to release the extinguishing agent.',
      Icons.pan_tool_alt_rounded,
    ),
    (
      2,
      'Safety Pin & Tamper Seal',
      'Prevents accidental discharge. Pull the pin firmly before using.',
      Icons.lock_open_rounded,
    ),
    (
      3,
      'Carrying Handle',
      'Used to lift, hold, and carry the extinguisher steadily.',
      Icons.work_outline_rounded,
    ),
    (
      4,
      'Pressure Gauge',
      'Shows if the extinguisher is ready. The needle should stay in the green zone.',
      Icons.speed_rounded,
    ),
    (
      5,
      'Discharge Hose & Nozzle',
      'Directs the spray safely toward the base of the fire.',
      Icons.gps_fixed_rounded,
    ),
    (
      6,
      'Cylinder Tank',
      'Strong metal body holding the pressurized extinguishing agent.',
      Icons.fire_extinguisher_rounded,
    ),
    (
      7,
      'Instruction Label',
      'Shows fire classes (A–K), operating steps, and safety warnings.',
      Icons.label_important_outline_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parts of an Extinguisher')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    'Labeled Extinguisher Diagram',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 290,
                    child: CustomPaint(
                      painter: _LabeledExtinguisherPainter(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Simple Explanations',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ..._parts.map(
            (part) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.darkNavy,
                    foregroundColor: AppTheme.pureWhite,
                    child: Text(
                      '${part.$1}',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  title: Text(
                    part.$2,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(part.$3),
                  trailing: Icon(part.$4, color: AppTheme.fireRed),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabeledExtinguisherPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width * 0.46;
    final top = size.height * 0.08;
    final bodyW = 92.0;
    final bodyH = 188.0;
    final bodyTop = top + 46;

    final redPaint = Paint()..color = AppTheme.fireRed;
    final navyPaint = Paint()..color = AppTheme.darkNavy;
    final shinePaint = Paint()..color = Colors.white.withValues(alpha: 0.22);
    final labelBgPaint = Paint()..color = AppTheme.pureWhite;
    final linePaint = Paint()
      ..color = AppTheme.navyMuted
      ..strokeWidth = 1.6;

    // Carrying handle (lower)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 42, top + 20, 40, 9),
        const Radius.circular(4),
      ),
      navyPaint,
    );

    // Discharge lever (upper)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 44, top + 4, 44, 9),
        const Radius.circular(4),
      ),
      navyPaint,
    );

    // Valve neck
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 14, top + 12, 28, 36),
        const Radius.circular(4),
      ),
      navyPaint,
    );

    // Safety pin ring
    final pinPaint = Paint()
      ..color = AppTheme.amber
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(Offset(cx - 2, top + 24), 7, pinPaint);

    // Pressure gauge
    canvas.drawCircle(Offset(cx + 16, top + 26), 9, labelBgPaint);
    canvas.drawCircle(
      Offset(cx + 16, top + 26),
      9,
      Paint()
        ..color = AppTheme.darkNavy
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    canvas.drawLine(
      Offset(cx + 16, top + 26),
      Offset(cx + 16, top + 20),
      Paint()
        ..color = AppTheme.safeGreen
        ..strokeWidth = 2.2,
    );

    // Discharge hose & nozzle
    final hosePaint = Paint()
      ..color = AppTheme.darkNavy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    final hosePath = Path()
      ..moveTo(cx + 14, top + 22)
      ..quadraticBezierTo(cx + 68, top + 26, cx + 66, bodyTop + 112);
    canvas.drawPath(hosePath, hosePaint);

    // Main cylinder tank
    final bodyRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(cx - bodyW / 2, bodyTop, bodyW, bodyH),
      topLeft: const Radius.circular(28),
      topRight: const Radius.circular(28),
      bottomLeft: const Radius.circular(10),
      bottomRight: const Radius.circular(10),
    );
    canvas.drawRRect(bodyRect, redPaint);

    // Specular highlight
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - bodyW / 2 + 12, bodyTop + 20, 12, bodyH - 36),
        const Radius.circular(6),
      ),
      shinePaint,
    );

    // Instruction label
    final labelRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - 32, bodyTop + 78, 64, 68),
      const Radius.circular(6),
    );
    canvas.drawRRect(labelRect, labelBgPaint);
    canvas.drawRect(
      Rect.fromLTWH(cx - 24, bodyTop + 90, 48, 8),
      navyPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(cx - 24, bodyTop + 106, 40, 5),
      Paint()..color = AppTheme.fireRed,
    );
    canvas.drawRect(
      Rect.fromLTWH(cx - 24, bodyTop + 118, 44, 5),
      Paint()..color = AppTheme.navyMuted,
    );
    canvas.drawRect(
      Rect.fromLTWH(cx - 24, bodyTop + 130, 32, 5),
      Paint()..color = AppTheme.navyMuted,
    );

    // Base stand
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - bodyW / 2 - 4, bodyTop + bodyH - 6, bodyW + 8, 12),
        const Radius.circular(4),
      ),
      navyPaint,
    );

    // Draw numbered callout badges & lines
    void drawCallout(int num, Offset target, Offset badge) {
      canvas.drawLine(target, badge, linePaint);
      canvas.drawCircle(target, 3.2, Paint()..color = AppTheme.fireRed);
      canvas.drawCircle(badge, 12, navyPaint);
      final tp = TextPainter(
        text: TextSpan(
          text: '$num',
          style: const TextStyle(
            color: AppTheme.pureWhite,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, badge - Offset(tp.width / 2, tp.height / 2));
    }

    drawCallout(1, Offset(cx - 42, top + 8), Offset(cx - 102, top + 8));
    drawCallout(2, Offset(cx - 8, top + 24), Offset(cx - 102, top + 40));
    drawCallout(3, Offset(cx - 42, top + 26), Offset(cx - 102, top + 74));
    drawCallout(4, Offset(cx + 22, top + 24), Offset(cx + 108, top + 24));
    drawCallout(5, Offset(cx + 66, bodyTop + 98), Offset(cx + 114, bodyTop + 98));
    drawCallout(6, Offset(cx - 44, bodyTop + 46), Offset(cx - 102, bodyTop + 46));
    drawCallout(7, Offset(cx + 32, bodyTop + 114), Offset(cx + 114, bodyTop + 148));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
