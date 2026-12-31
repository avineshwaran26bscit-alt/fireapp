import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class KitchenSafetyScreen extends StatelessWidget {
  const KitchenSafetyScreen({super.key});

  static const _prevention = <(String, String, IconData)>[
    (
      'Stay in the kitchen while cooking',
      'Never leave frying, boiling, or grilling food unattended — even for a few seconds.',
      Icons.visibility_rounded,
    ),
    (
      'Keep flammables away from burners',
      'Move dish towels, paper rolls, wooden spoons, and curtains well away from the stove.',
      Icons.no_food_rounded,
    ),
    (
      'Clean grease & oil buildup',
      'Regularly wipe stoves, chimneys, and oven trays so trapped grease cannot ignite.',
      Icons.cleaning_services_rounded,
    ),
    (
      'Check LPG gas hoses & regulator',
      'Replace cracked rubber tubes promptly and turn off the gas cylinder valve at night.',
      Icons.propane_tank_rounded,
    ),
    (
      'Turn pot handles inward',
      'Prevents accidental spills of hot oil or boiling water — especially around children.',
      Icons.soup_kitchen_rounded,
    ),
  ];

  static const _panFireSteps = <(String, String)>[
    ('1', 'Turn off the stove/heat immediately if it is safe to reach the knob.'),
    ('2', 'Slide a fitted metal lid or fire blanket gently over the pan to smother the flames.'),
    ('3', 'Leave the lid on until the pan cools completely — removing it early can re-ignite the oil.'),
    ('4', 'NEVER carry a burning pan, and NEVER pour water on a grease or oil fire.'),
    ('5', 'If flames spread beyond the pan, evacuate everyone, close the door, and call 101 / 112.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kitchen Fire Safety')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.fireRed,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.dangerous_rounded, color: AppTheme.pureWhite, size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'NEVER pour water on a grease or cooking oil (Class K) fire! Water explodes into steam and spreads flaming oil.',
                    style: TextStyle(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Common Kitchen Fire Hazards',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          const _KitchenHazardCard(
            title: 'Overheated Cooking Oil',
            detail: 'Oil can auto-ignite if left unattended on high flame.',
            icon: Icons.local_fire_department_rounded,
          ),
          const SizedBox(height: 8),
          const _KitchenHazardCard(
            title: 'LPG Gas Cylinder Leaks',
            detail: 'Worn rubber tubes or loose regulators release explosive gas.',
            icon: Icons.propane_tank_rounded,
          ),
          const SizedBox(height: 8),
          const _KitchenHazardCard(
            title: 'Grease Buildup & Loose Clutter',
            detail: 'Oily exhaust hoods, dish towels, and paper bags catch fire quickly.',
            icon: Icons.warning_amber_rounded,
          ),
          const SizedBox(height: 16),
          Text(
            'If a Pan Catches Fire',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: _panFireSteps
                    .map(
                      (s) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 13,
                              backgroundColor: AppTheme.darkNavy,
                              foregroundColor: AppTheme.pureWhite,
                              child: Text(
                                s.$1,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                s.$2,
                                style: const TextStyle(fontSize: 13, height: 1.35),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Everyday Kitchen Prevention',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ..._prevention.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.darkNavy,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.$3, color: AppTheme.pureWhite, size: 22),
                  ),
                  title: Text(
                    item.$1,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(item.$2),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: AppTheme.safeGreen.withValues(alpha: 0.1),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(Icons.check_circle_rounded,
                      color: AppTheme.safeGreen, size: 24),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Best kitchen equipment: a Fire Blanket and a Wet Chemical (Yellow Band, Class K) extinguisher.',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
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
    );
  }
}

class _KitchenHazardCard extends StatelessWidget {
  const _KitchenHazardCard({
    required this.title,
    required this.detail,
    required this.icon,
  });

  final String title;
  final String detail;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.fireRed.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppTheme.fireRed, size: 22),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text(detail),
      ),
    );
  }
}
