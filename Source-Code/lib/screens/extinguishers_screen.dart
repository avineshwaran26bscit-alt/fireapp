import 'package:material_ui/material_ui.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';
import 'extinguisher_parts_screen.dart';
import 'fire_classes_screen.dart';
import 'pass_method_screen.dart';

class ExtinguishersScreen extends StatefulWidget {
  const ExtinguishersScreen({super.key});

  @override
  State<ExtinguishersScreen> createState() => _ExtinguishersScreenState();
}

class _ExtinguishersScreenState extends State<ExtinguishersScreen> {
  int _activePassStep = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pass = FireWiseData.passSteps;

    return Scaffold(
      appBar: AppBar(title: const Text('Fire Extinguisher Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const FireClassesScreen()),
              ),
              icon: const Icon(Icons.table_chart_outlined),
              label: const Text('Open Fire Classes & Compatibility Chart'),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ExtinguisherPartsScreen(),
                ),
              ),
              icon: const Icon(Icons.architecture_rounded),
              label: const Text('View Labeled Extinguisher Parts Diagram'),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const PassMethodScreen()),
              ),
              icon: const Icon(Icons.pan_tool_alt_rounded),
              label: const Text('Illustrated P.A.S.S. Method Guide'),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Types of Fire Extinguishers',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ...FireWiseData.extinguisherTypes.map(
            (type) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Illustrated Extinguisher Cylinder
                      Container(
                        width: 68,
                        height: 98,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppTheme.offWhite,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.slateBorder),
                        ),
                        child: CustomPaint(
                          painter: _ExtinguisherPainter(
                            bandColor: type.bandColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  type.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: type.bandColor,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    type.bandLabel,
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      color: type.bandColor.computeLuminance() > 0.55
                                          ? AppTheme.darkNavy
                                          : AppTheme.pureWhite,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Best for: ${type.bestFor}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                                color: AppTheme.darkNavy,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Uses: ${type.uses}',
                              style: const TextStyle(fontSize: 12.5, height: 1.3),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Limitations: ${type.limitations}',
                              style: const TextStyle(
                                fontSize: 12.5,
                                height: 1.3,
                                color: AppTheme.fireRedDark,
                                fontWeight: FontWeight.w600,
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
          const SizedBox(height: 12),
          Text(
            'The P.A.S.S. Technique',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(pass.length, (index) {
                      final step = pass[index];
                      final selected = index == _activePassStep;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ChoiceChip(
                            showCheckmark: false,
                            selected: selected,
                            onSelected: (_) =>
                                setState(() => _activePassStep = index),
                            label: Center(
                              child: Text(
                                step.letter,
                                style: const TextStyle(fontWeight: FontWeight.w800),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: scheme.primaryContainer,
                        foregroundColor: scheme.primary,
                        child: Icon(pass[_activePassStep].icon),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pass[_activePassStep].title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              pass[_activePassStep].description,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(height: 1.4),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: _activePassStep > 0
                            ? () => setState(() => _activePassStep--)
                            : null,
                        child: const Text('Previous'),
                      ),
                      Text('${_activePassStep + 1} / ${pass.length}'),
                      FilledButton.tonal(
                        onPressed: _activePassStep < pass.length - 1
                            ? () => setState(() => _activePassStep++)
                            : () => setState(() => _activePassStep = 0),
                        child: Text(
                          _activePassStep < pass.length - 1 ? 'Next' : 'Restart',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExtinguisherPainter extends CustomPainter {
  const _ExtinguisherPainter({required this.bandColor});

  final Color bandColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyPaint = Paint()..color = AppTheme.fireRed;
    final darkPaint = Paint()..color = AppTheme.darkNavy;
    final bandPaint = Paint()..color = bandColor;
    final shinePaint = Paint()..color = Colors.white.withValues(alpha: 0.28);

    // Handle & valve
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.36, h * 0.04, w * 0.28, h * 0.12),
        const Radius.circular(3),
      ),
      darkPaint,
    );
    canvas.drawRect(Rect.fromLTWH(w * 0.22, h * 0.06, w * 0.16, h * 0.04), darkPaint);

    // Nozzle hose
    final hosePaint = Paint()
      ..color = AppTheme.darkNavy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    final hosePath = Path()
      ..moveTo(w * 0.62, h * 0.1)
      ..quadraticBezierTo(w * 0.9, h * 0.12, w * 0.86, h * 0.52);
    canvas.drawPath(hosePath, hosePaint);

    // Main red cylinder
    final bodyRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.22, h * 0.18, w * 0.52, h * 0.74),
      topLeft: const Radius.circular(14),
      topRight: const Radius.circular(14),
      bottomLeft: const Radius.circular(6),
      bottomRight: const Radius.circular(6),
    );
    canvas.drawRRect(bodyRect, bodyPaint);

    // Color-coded identification band
    canvas.drawRect(
      Rect.fromLTWH(w * 0.22, h * 0.42, w * 0.52, h * 0.22),
      bandPaint,
    );

    // Specular highlight stripe
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.28, h * 0.24, w * 0.08, h * 0.6),
        const Radius.circular(4),
      ),
      shinePaint,
    );

    // Base stand
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.9, w * 0.6, h * 0.07),
        const Radius.circular(3),
      ),
      darkPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ExtinguisherPainter oldDelegate) =>
      oldDelegate.bandColor != bandColor;
}
