import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'emergency_kit_screen.dart';

class PreparednessGuideScreen extends StatelessWidget {
  const PreparednessGuideScreen({super.key});

  static const _sections = <(String, IconData, Color, List<String>)>[
    (
      '1. Make an Escape Plan',
      Icons.map_outlined,
      AppTheme.darkNavy,
      [
        'Identify at least two exits from every room (a door and a window or secondary door).',
        'Pick one safe outdoor assembly point where everyone meets after evacuating.',
        'Practice the route with family, roommates, or coworkers twice a year — including in low light.',
      ],
    ),
    (
      '2. Prepare an Emergency Kit',
      Icons.medical_services_outlined,
      AppTheme.fireRed,
      [
        'Flashlight with spare batteries and a whistle to signal for help.',
        'Basic first-aid supplies, face masks/cloths, and essential medications.',
        'Bottled water, a portable phone charger/power bank, and sturdy shoes near your bed.',
      ],
    ),
    (
      '3. Protect Important Info & Contacts',
      Icons.contact_phone_outlined,
      AppTheme.darkNavy,
      [
        'Save local fire, police, and ambulance numbers in every phone and post them near exits.',
        'Keep copies of IDs, insurance policies, and medical details in a fireproof pouch or cloud storage.',
        'Share emergency contact info for vulnerable family members, children, or pets.',
      ],
    ),
    (
      '4. Check Fire Safety Equipment',
      Icons.fire_extinguisher_rounded,
      AppTheme.fireRed,
      [
        'Install smoke alarms on every floor and inside/outside sleeping areas.',
        'Keep an ABC fire extinguisher near the kitchen and garage, and verify the pressure gauge is green.',
        'Consider a fire blanket in the kitchen for smothering small pan fires.',
      ],
    ),
    (
      '5. Plan for Everyone',
      Icons.groups_rounded,
      AppTheme.darkNavy,
      [
        'Assign a helper for children, elderly family members, or anyone with mobility needs.',
        'Keep pet leashes and carriers easy to reach near the exit.',
        'Know how to shut off your main gas valve and electrical breaker if instructed to do so.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Preparedness')),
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
                Icon(Icons.shield_rounded, color: AppTheme.fireRed, size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Prepare Before It Happens',
                        style: TextStyle(
                          color: AppTheme.pureWhite,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'A few minutes of preparation today can save precious seconds during a real fire emergency.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EmergencyKitScreen()),
              ),
              icon: const Icon(Icons.checklist_rounded),
              label: const Text('Open Emergency Kit Checklist'),
            ),
          ),
          const SizedBox(height: 16),
          ..._sections.map(
            (section) => Padding(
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
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: section.$3,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              section.$2,
                              color: AppTheme.pureWhite,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              section.$1,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 20),
                      ...section.$4.map(
                        (point) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                color: AppTheme.safeGreen,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  point,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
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
