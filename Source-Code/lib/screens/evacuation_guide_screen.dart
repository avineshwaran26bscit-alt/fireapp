import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class EvacuationGuideScreen extends StatelessWidget {
  const EvacuationGuideScreen({super.key});

  static const _evacuateNow = <(String, String, IconData)>[
    (
      'The fire is spreading rapidly',
      'If flames are larger than a small wastebasket or moving toward walls and curtains, leave immediately.',
      Icons.local_fire_department_rounded,
    ),
    (
      'You have no clear escape route',
      'Never let the fire get between you and your exit door.',
      Icons.exit_to_app_rounded,
    ),
    (
      'Thick smoke is filling the room',
      'Smoke reduces visibility and contains toxic gases. Stay low and evacuate at once.',
      Icons.cloud_outlined,
    ),
    (
      'You do not have the right extinguisher',
      'Using the wrong agent (such as water on grease or electrical fires) can make it much worse.',
      Icons.block_rounded,
    ),
    (
      'Your extinguisher runs low or fails',
      'Do not stop to look for another one — close the door behind you and get outside.',
      Icons.battery_alert_rounded,
    ),
    (
      'Flammable gas, fuels, or chemicals are nearby',
      'Risk of explosion is high. Evacuate everyone and warn firefighters from a safe distance.',
      Icons.dangerous_rounded,
    ),
  ];

  static const _precautions = <(String, String, IconData)>[
    (
      'Keep exits unblocked',
      'Clear hallways, stairwells, and doors so everyone can escape fast.',
      Icons.door_front_door_outlined,
    ),
    (
      'Use stairs, never elevators',
      'Elevators can stall or open onto a burning floor during power loss.',
      Icons.stairs_rounded,
    ),
    (
      'Check closed doors with the back of your hand',
      'If a door feels hot, do not open it — use an alternate escape route.',
      Icons.back_hand_outlined,
    ),
    (
      'Close doors behind you',
      'Closing doors slows the spread of fire and smoke while you evacuate.',
      Icons.sensor_door_outlined,
    ),
    (
      'Never re-enter a burning building',
      'Wait at your designated outside assembly point until firefighters clear it.',
      Icons.do_not_step_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Precautions & Evacuation')),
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
                Icon(Icons.directions_run_rounded,
                    color: AppTheme.pureWhite, size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Lives Come First',
                        style: TextStyle(
                          color: AppTheme.pureWhite,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Only fight a small fire if trained and safe. When in doubt, evacuate and call emergency services immediately.',
                        style: TextStyle(
                          color: AppTheme.pureWhite,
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
          const SizedBox(height: 18),
          Text(
            'When to Evacuate Immediately',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ..._evacuateNow.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.fireRed.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.$3, color: AppTheme.fireRed, size: 22),
                  ),
                  title: Text(
                    item.$1,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(item.$2),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Important Fire Safety Precautions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          ..._precautions.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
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
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(item.$2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
