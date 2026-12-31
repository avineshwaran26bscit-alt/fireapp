import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class PassMethodScreen extends StatelessWidget {
  const PassMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = <(String, String, String, _PassIllustrationType)>[
      (
        'P',
        'Pull the Pin',
        'Pull the safety pin firmly at the top to break the tamper seal and unlock the lever.',
        _PassIllustrationType.pull,
      ),
      (
        'A',
        'Aim Low',
        'Point the nozzle or hose directly at the base of the fire — not at the top of the flames.',
        _PassIllustrationType.aim,
      ),
      (
        'S',
        'Squeeze the Lever',
        'Squeeze the top lever slowly and evenly to discharge the extinguishing agent.',
        _PassIllustrationType.squeeze,
      ),
      (
        'S',
        'Sweep Side to Side',
        'Sweep the nozzle smoothly from side to side across the base until the fire is fully out.',
        _PassIllustrationType.sweep,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('P.A.S.S. Method Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          // Prominent Warning Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.fireRed.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.fireRed.withValues(alpha: 0.55),
                width: 1.5,
              ),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: AppTheme.fireRed,
                  size: 28,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Important Safety Warning',
                        style: TextStyle(
                          color: AppTheme.fireRedDark,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Always follow proper fire-safety training and the manufacturer instructions printed on your extinguisher. Only attempt to fight a small fire when you have a clear escape route behind you — otherwise evacuate immediately and call emergency services.',
                        style: TextStyle(
                          color: AppTheme.darkNavy,
                          fontSize: 13,
                          height: 1.38,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...steps.map(
            (step) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 92,
                        height: 92,
                        decoration: BoxDecoration(
                          color: AppTheme.offWhite,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.slateBorder),
                        ),
                        child: CustomPaint(
                          painter: _PassStepPainter(type: step.$4),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: AppTheme.darkNavy,
                                  foregroundColor: AppTheme.pureWhite,
                                  child: Text(
                                    step.$1,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    step.$2,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(fontWeight: FontWeight.w800),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              step.$3,
                              style: const TextStyle(
                                fontSize: 13,
                                height: 1.38,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _PassIllustrationType { pull, aim, squeeze, sweep }

class _PassStepPainter extends CustomPainter {
  const _PassStepPainter({required this.type});

  final _PassIllustrationType type;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final navy = Paint()..color = AppTheme.darkNavy;
    final red = Paint()..color = AppTheme.fireRed;
    final amber = Paint()..color = AppTheme.amber;

    switch (type) {
      case _PassIllustrationType.pull:
        // Valve block
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.34, h * 0.38, w * 0.28, h * 0.26),
            const Radius.circular(6),
          ),
          navy,
        );
        // Red tank top
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            Rect.fromLTWH(w * 0.28, h * 0.62, w * 0.4, h * 0.26),
            topLeft: const Radius.circular(14),
            topRight: const Radius.circular(14),
          ),
          red,
        );
        // Pin shaft + amber pull ring
        canvas.drawLine(
          Offset(w * 0.42, h * 0.48),
          Offset(w * 0.2, h * 0.48),
          Paint()
            ..color = AppTheme.amber
            ..strokeWidth = 3,
        );
        canvas.drawCircle(
          Offset(w * 0.16, h * 0.48),
          7,
          Paint()
            ..color = AppTheme.amber
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
        // Pull arrow left
        final arrow = Paint()
          ..color = AppTheme.fireRed
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(Offset(w * 0.32, h * 0.24), Offset(w * 0.12, h * 0.24), arrow);
        canvas.drawLine(Offset(w * 0.12, h * 0.24), Offset(w * 0.2, h * 0.16), arrow);
        canvas.drawLine(Offset(w * 0.12, h * 0.24), Offset(w * 0.2, h * 0.32), arrow);

      case _PassIllustrationType.aim:
        // Nozzle on left
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.1, h * 0.54, w * 0.26, h * 0.12),
            const Radius.circular(4),
          ),
          navy,
        );
        // Dashed aim line to base of flame
        final aimPaint = Paint()
          ..color = AppTheme.darkNavy
          ..strokeWidth = 2;
        canvas.drawLine(Offset(w * 0.38, h * 0.62), Offset(w * 0.66, h * 0.72), aimPaint);
        // Target circle at base
        canvas.drawCircle(
          Offset(w * 0.72, h * 0.74),
          9,
          Paint()
            ..color = AppTheme.safeGreen
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5,
        );
        // Flame
        final flame = Path()
          ..moveTo(w * 0.72, h * 0.2)
          ..quadraticBezierTo(w * 0.9, h * 0.52, w * 0.72, h * 0.78)
          ..quadraticBezierTo(w * 0.54, h * 0.52, w * 0.72, h * 0.2);
        canvas.drawPath(flame, red);
        final innerFlame = Path()
          ..moveTo(w * 0.72, h * 0.4)
          ..quadraticBezierTo(w * 0.81, h * 0.58, w * 0.72, h * 0.74)
          ..quadraticBezierTo(w * 0.63, h * 0.58, w * 0.72, h * 0.4);
        canvas.drawPath(innerFlame, amber);

      case _PassIllustrationType.squeeze:
        // Bottom handle
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.22, h * 0.54, w * 0.56, h * 0.12),
            const Radius.circular(5),
          ),
          navy,
        );
        // Upper lever angled down
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.22, h * 0.36, w * 0.54, h * 0.12),
            const Radius.circular(5),
          ),
          red,
        );
        // Downward squeeze arrows
        final arrow = Paint()
          ..color = AppTheme.darkNavy
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(Offset(w * 0.5, h * 0.14), Offset(w * 0.5, h * 0.31), arrow);
        canvas.drawLine(Offset(w * 0.5, h * 0.31), Offset(w * 0.42, h * 0.23), arrow);
        canvas.drawLine(Offset(w * 0.5, h * 0.31), Offset(w * 0.58, h * 0.23), arrow);
        // Tank top
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            Rect.fromLTWH(w * 0.34, h * 0.66, w * 0.32, h * 0.22),
            topLeft: const Radius.circular(10),
            topRight: const Radius.circular(10),
          ),
          red,
        );

      case _PassIllustrationType.sweep:
        // Spray cone
        final spray = Path()
          ..moveTo(w * 0.5, h * 0.2)
          ..lineTo(w * 0.2, h * 0.68)
          ..lineTo(w * 0.8, h * 0.68)
          ..close();
        canvas.drawPath(
          spray,
          Paint()..color = AppTheme.darkNavy.withValues(alpha: 0.14),
        );
        // Nozzle dot
        canvas.drawCircle(Offset(w * 0.5, h * 0.2), 7, navy);
        // Base flame strip
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.18, h * 0.64, w * 0.64, h * 0.12),
            const Radius.circular(6),
          ),
          amber,
        );
        // Double-headed horizontal sweep arrow
        final arrow = Paint()
          ..color = AppTheme.fireRed
          ..strokeWidth = 2.8
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(Offset(w * 0.16, h * 0.84), Offset(w * 0.84, h * 0.84), arrow);
        canvas.drawLine(Offset(w * 0.16, h * 0.84), Offset(w * 0.25, h * 0.76), arrow);
        canvas.drawLine(Offset(w * 0.16, h * 0.84), Offset(w * 0.25, h * 0.92), arrow);
        canvas.drawLine(Offset(w * 0.84, h * 0.84), Offset(w * 0.75, h * 0.76), arrow);
        canvas.drawLine(Offset(w * 0.84, h * 0.84), Offset(w * 0.75, h * 0.92), arrow);
    }
  }

  @override
  bool shouldRepaint(covariant _PassStepPainter oldDelegate) =>
      oldDelegate.type != type;
}
