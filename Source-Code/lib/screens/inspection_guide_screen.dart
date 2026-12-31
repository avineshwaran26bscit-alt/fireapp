import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class InspectionGuideScreen extends StatelessWidget {
  const InspectionGuideScreen({super.key});

  static const _steps = <(String, String, String, IconData, Color)>[
    (
      '1. Check Extinguisher Labels',
      'Make sure the front label is clean, undamaged, and facing outward so anyone can read it immediately.',
      'Confirm the fire class symbols (A, B, C, K), operating instructions, and safety warnings are fully legible.',
      Icons.label_important_outline_rounded,
      AppTheme.darkNavy,
    ),
    (
      '2. Check Pressure Indicators',
      'Look closely at the pressure gauge dial at the top valve.',
      '• Green Zone = Ready to use.\n• Left (Low / Red) = Undercharged — service or replace.\n• Right (Over / Red) = Overpressurized — report immediately.',
      Icons.speed_rounded,
      AppTheme.safeGreen,
    ),
    (
      '3. Check Expiry & Hydro-Test Dates',
      'Inspect the stamped manufacturing date and the hanging service tag.',
      'Ensure the extinguisher is within its service life and has not passed its scheduled refill or hydro-test expiry date.',
      Icons.event_available_rounded,
      AppTheme.amber,
    ),
    (
      '4. Review Maintenance Records',
      'Verify that monthly visual checks and annual professional servicing are documented.',
      'Each inspection tag should show the date, inspector initials, and any corrective actions taken. Keep a central logbook for audits.',
      Icons.assignment_turned_in_rounded,
      AppTheme.fireRed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Extinguisher Inspection Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.darkNavy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.fact_check_rounded,
                    color: AppTheme.fireRed, size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Inspect fire extinguishers visually once a month and arrange certified professional servicing once a year.',
                    style: TextStyle(color: AppTheme.pureWhite, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ..._steps.map(
            (step) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: step.$5,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              step.$4,
                              color: AppTheme.pureWhite,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              step.$1,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 18),
                      Text(
                        step.$2,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        step.$3,
                        style: const TextStyle(fontSize: 13, height: 1.4),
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
